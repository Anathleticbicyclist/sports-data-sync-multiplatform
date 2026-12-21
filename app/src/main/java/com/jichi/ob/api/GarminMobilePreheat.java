package com.jichi.ob.api;

import java.net.URLEncoder;
import java.util.List;
import java.util.Locale;
import java.util.Random;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;

import org.json.JSONObject;

/**
 * Garmin mobile SSO login preheat bridge (9.8.3).
 *
 * International-only: load the mobile sign-in page first (as the iOS app
 * web view does), harvest the Set-Cookie session into a Cookie header, pause
 * 2-5s, then rebuild the credential POST reusing that session and carrying
 * Referer / Accept-Language.
 *
 * China (ssoOrigin ends with ".cn"): the request is returned untouched - no
 * GET, no pause, no Cookie/Referer/Accept-Language headers. The existing CN
 * branch behaviour is preserved byte-for-byte.
 *
 * Preheat GET failure or any bridge exception: fall back to the original
 * request (old direct POST) instead of failing the whole login. Cookie values
 * are never written to logs; only the cookie names and the status code are.
 */
public final class GarminMobilePreheat {

    private static final String TAG = "GarminPreheat";

    private GarminMobilePreheat() {
    }

    private static final String UA =
            "Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148";

    /**
     * Attach a preheated session to the existing POST request.
     *
     * @param req         the request already built by the caller (kept as-is on
     *                    CN or on any preheat failure)
     * @param client      OkHttp client used for the warm-up GET
     * @param clientId    SSO channel client id
     * @param serviceUrl  SSO channel service url
     * @param ssoOrigin   SSO origin, e.g. https://sso.garmin.com / https://sso.garmin.cn
     * @return the request to execute; never null on the CN/fallback path
     */
    public static Request attachPreheat(Request req, OkHttpClient client,
                                        String clientId, String serviceUrl, String ssoOrigin) {
        if (req == null) {
            return req;
        }
        boolean cn = ssoOrigin != null && ssoOrigin.contains(".cn");
        if (cn) {
            // China branch: keep existing behaviour exactly.
            return req;
        }

        String cookieHeader = "";
        String referer = null;
        try {
            String encService = URLEncoder.encode(serviceUrl == null ? "" : serviceUrl, "UTF-8");
            String signinUrl = ssoOrigin + "/mobile/sso/en_US/sign-in?clientId="
                    + clientId + "&service=" + encService;

            Request getReq = new Request.Builder()
                    .url(signinUrl)
                    .header("User-Agent", UA)
                    .header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
                    .header("Accept-Language", "en-US,en;q=0.9")
                    .get()
                    .build();

            Response resp = client.newCall(getReq).execute();
            List<String> cookies = resp.headers("Set-Cookie");
            StringBuilder cb = new StringBuilder();
            StringBuilder names = new StringBuilder();
            try {
                for (String c : cookies) {
                    if (c == null) {
                        continue;
                    }
                    int semi = c.indexOf(';');
                    String nv = (semi >= 0 ? c.substring(0, semi) : c).trim();
                    if (nv.length() == 0) {
                        continue;
                    }
                    int eq = nv.indexOf('=');
                    String name = eq >= 0 ? nv.substring(0, eq) : nv;
                    if (cb.length() > 0) {
                        cb.append("; ");
                    }
                    cb.append(nv);
                    if (names.length() > 0) {
                        names.append(",");
                    }
                    names.append(name);
                }
                cookieHeader = cb.toString();
            } finally {
                int code = resp.code();
                resp.close();
                // Self-proof: warm-up URL, HTTP status and cookie names only.
                // Cookie values are deliberately never logged.
                Log.i(TAG, String.format(Locale.US,
                        "preheat GET %s status=%d cookies=[%s]",
                        signinUrl, code, names));
            }
            referer = signinUrl;

            long delay = 2000 + new Random().nextInt(3001);
            try {
                Thread.sleep(delay);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        } catch (Exception ignore) {
            // Preheat transient failure: fall back to the plain direct POST.
            Log.i(TAG, "preheat failed, fall back to direct POST");
            cookieHeader = "";
            referer = null;
        }

        Request.Builder rb = req.newBuilder();
        rb.header("Accept-Language", "en-US,en;q=0.9");
        if (referer != null) {
            rb.header("Referer", referer);
        }
        if (cookieHeader.length() > 0) {
            rb.header("Cookie", cookieHeader);
        }
        return rb.build();
    }

    /**
     * Rate-limit classification. HTTP 429 and 427 are rate limits; a JSON
     * body whose error.status-code is 429 is also treated as a rate limit even
     * when the HTTP status is something else.
     */
    public static boolean isRateLimited(int code, String body) {
        if (code == 429 || code == 427) {
            return true;
        }
        if (body == null || body.length() == 0) {
            return false;
        }
        try {
            JSONObject j = new JSONObject(body);
            JSONObject err = j.optJSONObject("error");
            if (err != null) {
                String statusCode = err.optString("status-code", "");
                if ("429".equals(statusCode)) {
                    return true;
                }
            }
        } catch (Exception ignore) {
            // Malformed body: do not treat as a limit.
        }
        return false;
    }

    /**
     * One-time legacy cooldown migration (9.8.3).
     *
     * Old keys were stored per channel (clientId x email). If all channels of a region were
     * cooled, keep the latest remaining expiry under the new account-level v2 key; single-channel
     * leftovers are dropped. Old keys are removed afterwards; a marker prevents re-running.
     *
     * New v2 keys follow the same segment order as the read side:
     *   garmin_<region>_v2_cooldown_all
     * where region is "cn" or "com".
     *
     * Note: legacy keys hold only hash codes, so the all-vs-single-channel judgment is an
     * approximation at region granularity (channel count CN=2, COM=4).
     */
    public static void migrateLegacyCooldown(Context ctx) {
        if (ctx == null) {
            return;
        }
        try {
            SharedPreferences sp = ctx.getSharedPreferences("garmin_cooldown", Context.MODE_PRIVATE);
            String mark = "garmin_cooldown_migrated";
            if (sp.getBoolean(mark, false)) {
                return;
            }
            java.util.Set<String> keys = sp.getAll().keySet();
            long cnMax = 0;
            long comMax = 0;
            int cnCount = 0;
            int comCount = 0;
            long now = System.currentTimeMillis();
            for (String k : keys) {
                if (k == null) {
                    continue;
                }
                if (k.contains("_v2_")) {
                    continue;
                }
                long until = sp.getLong(k, 0L);
                if (until <= now) {
                    continue;
                }
                if (k.startsWith("garmin_cn_")) {
                    cnCount++;
                    if (until > cnMax) {
                        cnMax = until;
                    }
                } else if (k.startsWith("garmin_com_")) {
                    comCount++;
                    if (until > comMax) {
                        comMax = until;
                    }
                }
            }
            SharedPreferences.Editor ed = sp.edit();
            if (cnCount >= 2 && cnMax > 0) {
                ed.putLong("garmin_cn_v2_cooldown_all", cnMax);
            }
            if (comCount >= 4 && comMax > 0) {
                ed.putLong("garmin_com_v2_cooldown_all", comMax);
            }
            for (String k : keys) {
                if (k == null) {
                    continue;
                }
                // Preserve the new account-level v2 keys; remove legacy leftovers.
                if (!k.contains("_v2_")) {
                    ed.remove(k);
                }
            }
            ed.putBoolean(mark, true);
            ed.apply();
        } catch (Exception ignore) {
            // Migration must never break startup.
        }
    }

    /**
     * OAuth1 entry cooldown gate (9.8.3 P0-1).
     *
     * Reads the same v2 account-level cooldown as the read side: the account key
     * garmin_&lt;region&gt;_v2_cooldown_&lt;emailHash&gt; and the region key
     * garmin_&lt;region&gt;_v2_cooldown_all are both read and the larger remaining
     * expiry wins. A hit means the caller must not issue any SSO request and
     * should return null without touching the network.
     *
     * @param ctx    application context (null -> not blocked)
     * @param email  login email (blank -> only the region all key applies)
     * @param isCN   true for the Garmin China region, false for international
     * @return true if the account is still inside the cooldown window
     */
    public static boolean isOAuth1Blocked(Context ctx, String email, boolean isCN) {
        if (ctx == null) {
            return false;
        }
        try {
            SharedPreferences sp = ctx.getSharedPreferences("garmin_cooldown", Context.MODE_PRIVATE);
            String region = isCN ? "cn" : "com";
            long now = System.currentTimeMillis();
            long until = 0L;
            boolean hasEmail = email != null && email.trim().length() > 0;
            if (hasEmail) {
                String accKey = "garmin_" + region + "_v2_cooldown_" + email.hashCode();
                until = sp.getLong(accKey, 0L);
            }
            String allKey = "garmin_" + region + "_v2_cooldown_all";
            long untilAll = sp.getLong(allKey, 0L);
            if (untilAll > until) {
                until = untilAll;
            }
            return until > now;
        } catch (Exception ignore) {
            // Gate must never crash login; treat as not blocked.
            return false;
        }
    }
}
