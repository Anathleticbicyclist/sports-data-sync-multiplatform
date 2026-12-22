package com.jichi.ob.api;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * v9.8.4 室内FIT桥类（咕咚室内记录「能传」改造，独立编译入 classes6.dex）。
 *
 * 背景：咕咚室内记录（is_in_room=1）详情 points=[]、total_length=0，但有
 *      时长(total_time)、热量(total_calories)、心率序列(heart_rate: epoch秒→bpm, 5秒/点)、
 *      运动类型(sports_type) 与 hrdevice.heart_ext(avg/max)。
 *      v9.8.4 空GPX修复轮对室内记录直接拦截（不生成不上传），本轮改为：
 *      室内无GPS时生成「带统计+心率序列」的合法 FIT（file_id/event/device_info/
 *      session/lap/activity + record(仅timestamp+heart_rate)），不编造GPS轨迹、
 *      不生成空GPX；目标迈金/佳明/iGPSPORT 可按 FIT 正常接收（上传端按魔数识别 .fit）。
 * 字段不足（无开始时间，或时长/热量/心率全无）时抛明确错误说明缺什么，由调用方判失败。
 *
 * 布局口径：file_id/event/device_info/session/lap/activity 采用 GpxToFitConverter.buildFitBody
 *      同款已验证消息布局（含 Garmin SDK 21.176 权威 session/lap 字段号），但：
 *      - 不写任何 position_lat/lon/start_position（室内无GPS，不编造坐标）；
 *      - record 消息只带 timestamp(253)+heart_rate(3)，每个心率采样一条；
 *      - activity f5 local_timestamp = UTC时间戳+28800（北京本地时间），
 *        按 iGPSPORT 反推时区(local-timestamp)的实测口径，避免显示早8小时。
 */
public final class CodoonIndoorFit {

    private static final long FIT_EPOCH_OFFSET = 631065600L;
    private static final ZoneId CN = ZoneId.of("Asia/Shanghai");

    private CodoonIndoorFit() {
    }

    private static final int[] CRC_TABLE = {
        0x0000, 0xCC01, 0xD801, 0x1400, 0xF001, 0x3C00, 0x2800, 0xE401,
        0xA001, 0x6C00, 0x7800, 0xB401, 0x5000, 0x9C01, 0x8801, 0x4400
    };

    /** 咕咚 sports_type → FIT (sport, sub_sport)：2=室内骑行 1=室内跑步 0=室内步行，其余兜底室内骑行 */
    private static int sport(int codoonType) {
        if (codoonType == 1) return 1;   // running
        if (codoonType == 0) return 11;  // walking（室内无GPS按室内步行）
        return 2;                        // cycling
    }

    private static int subSport(int codoonType) {
        if (codoonType == 1) return 14;  // indoor_running
        if (codoonType == 0) return 16;  // indoor_walking
        return 6;                        // indoor_cycling
    }

    /**
     * 从咕咚 get_single_log 响应（或 data 对象原文）构建室内 FIT。
     * @param bodyJson 完整响应体 {"data":{...}} 或 data 对象原文
     * @param extra    记录 extra 原文（route_id|room 组合编码），仅用于错误提示
     * @throws IllegalArgumentException 字段不足时抛出，信息明确列出缺什么
     */
    public static byte[] buildIndoorFit(String bodyJson, String extra) {
        JSONObject root;
        try {
            root = new JSONObject(bodyJson);
        } catch (Exception e) {
            throw new IllegalArgumentException("咕咚室内详情解析失败，无法生成室内FIT");
        }
        JSONObject data = root.optJSONObject("data");
        if (data == null) data = root;

        // ---- 开始时间：StartDateTime(毫秒) 优先，start_time(北京时间墙钟) 兜底 ----
        long startMs = data.optLong("StartDateTime", 0L);
        if (startMs <= 0) {
            String st = data.optString("start_time", "");
            startMs = parseIsoMs(st);
        }
        if (startMs <= 0) {
            throw new IllegalArgumentException("咕咚室内记录缺少开始时间，无法生成有效FIT（缺 start_time/StartDateTime）");
        }

        // ---- 统计 ----
        long totalSec = data.optLong("total_time", 0L);
        if (totalSec <= 0 && data.optLong("TotalTime", 0L) > 0) totalSec = data.optLong("TotalTime", 0L) / 1000L;
        int calories = data.optInt("total_calories", 0);

        // ---- 心率序列：heart_rate {epoch秒: bpm}，按时间升序 ----
        List<long[]> hr = new ArrayList<>(); // [tsSec, bpm]
        JSONObject hrObj = data.optJSONObject("heart_rate");
        if (hrObj != null) {
            List<String> keys = new ArrayList<>();
            java.util.Iterator<String> it = hrObj.keys();
            while (it.hasNext()) keys.add(it.next());
            Collections.sort(keys);
            for (String k : keys) {
                long ts;
                try {
                    ts = Long.parseLong(k.trim());
                } catch (Exception e) {
                    continue;
                }
                int bpm = hrObj.optInt(k, -1);
                if (bpm >= 0 && bpm <= 255) hr.add(new long[]{ts, bpm});
            }
        }

        // ---- avg/max 心率：序列实算优先，hrdevice.heart_ext 兜底 ----
        int avgHr = 0;
        int maxHr = 0;
        if (!hr.isEmpty()) {
            long sum = 0;
            for (long[] e : hr) {
                sum += e[1];
                if (e[1] > maxHr) maxHr = (int) e[1];
            }
            avgHr = (int) (sum / hr.size());
        }
        try {
            JSONObject dev = data.optJSONObject("hrdevice");
            JSONObject ext = dev == null ? null : dev.optJSONObject("heart_ext");
            if (ext != null) {
                if (avgHr <= 0) avgHr = ext.optInt("avg", 0);
                if (maxHr <= 0) maxHr = ext.optInt("max", 0);
            }
        } catch (Exception ignore) {
        }

        // ---- 字段不足明确拦截，说明缺什么 ----
        if (totalSec <= 0 && hr.isEmpty() && calories <= 0) {
            throw new IllegalArgumentException("咕咚室内记录缺少时长/热量/心率数据（total_time、total_calories、heart_rate 均为空），无法生成有效FIT");
        }
        if (totalSec <= 0 && hr.size() >= 2) {
            totalSec = Math.max(1L, hr.get(hr.size() - 1)[0] - hr.get(0)[0]);
        }
        if (totalSec <= 0) totalSec = 1L;

        int codoonSport = data.optInt("sports_type", 1);
        int sport = sport(codoonSport);
        int sub = subSport(codoonSport);

        long startSec = startMs / 1000L;
        long endSec = data.optLong("EndDateTime", 0L) / 1000L;
        if (endSec <= startSec) endSec = startSec + totalSec;
        long durMs = totalSec * 1000L;

        return build(startSec, endSec, durMs, calories, avgHr, maxHr, sport, sub, hr);
    }

    private static long parseIsoMs(String s) {
        if (s == null) return 0L;
        String t = s.trim().replace(' ', 'T');
        if (t.length() >= 19) t = t.substring(0, 19);
        try {
            LocalDateTime ldt = LocalDateTime.parse(t, DateTimeFormatter.ISO_LOCAL_DATE_TIME);
            return ldt.atZone(CN).toInstant().toEpochMilli();
        } catch (Exception e) {
            return 0L;
        }
    }

    // ================= FIT 字节组装 =================

    private static byte[] build(long startSec, long endSec, long durMs, int calories, int avgHr, int maxHr,
                                int sport, int sub, List<long[]> hr) {
        long fit0 = startSec - FIT_EPOCH_OFFSET;
        long fitLast = endSec - FIT_EPOCH_OFFSET;
        // activity f5 local_timestamp = 本消息 f253(timestamp)+8h（北京本地时间）。
        // iGPSPORT 按 local_timestamp-timestamp 反推时区（智骑 f5=timestamp+28800 实测口径），
        // 必须与同消息 timestamp 严格差 28800，否则时区反推错。
        long fitLocal = fitLast + 28800L;

        ByteArrayOutputStream o = new ByteArrayOutputStream();

        // --- file_id (local 0, global 0)：type=4(activity) manuf=255 product=1 ---
        write(o, def(0, 0, new int[][]{{0, 1, 0x00}, {1, 2, 0x84}, {2, 2, 0x84}, {4, 4, 0x86}}));
        ByteArrayOutputStream d = new ByteArrayOutputStream();
        u8(d, 0x00); u8(d, 4); u16(d, 255); u16(d, 1); u32(d, fit0);
        write(o, d);

        // --- event timer start (local 1, global 21) ---
        write(o, def(1, 21, new int[][]{{0, 4, 0x86}, {1, 1, 0x00}, {2, 1, 0x00}, {3, 1, 0x02}}));
        d = new ByteArrayOutputStream();
        u8(d, 0x01); u32(d, fit0); u8(d, 0); u8(d, 0); u8(d, 0);
        write(o, d);

        // --- device_info (local 2, global 23) ---
        write(o, def(2, 23, new int[][]{{0, 1, 0x00}, {1, 2, 0x84}, {253, 4, 0x86}}));
        d = new ByteArrayOutputStream();
        u8(d, 0x02); u8(d, 255); u16(d, 1); u32(d, fit0);
        write(o, d);

        // --- session (local 3, global 18)：buildFitBody 同款字段号，无 position 字段 ---
        write(o, def(3, 18, new int[][]{
            {253, 4, 0x86}, {2, 4, 0x86}, {5, 1, 0x00}, {6, 1, 0x00}, {7, 4, 0x86}, {8, 4, 0x86},
            {9, 4, 0x86}, {11, 2, 0x84}, {14, 2, 0x84}, {15, 2, 0x84}, {16, 1, 0x02}, {17, 1, 0x02},
            {18, 1, 0x02}, {19, 1, 0x02}, {20, 2, 0x84}, {21, 2, 0x84}, {22, 2, 0x84}, {23, 2, 0x84},
            {26, 1, 0x02}, {33, 1, 0x02}, {124, 2, 0x84}, {125, 2, 0x84}
        }));
        d = new ByteArrayOutputStream();
        u8(d, 0x03); u32(d, fitLast); u32(d, fit0);
        u8(d, sport); u8(d, sub);
        u32(d, durMs); u32(d, durMs); u32(d, 0); u16(d, clampU16(calories));
        u16(d, 0); u16(d, 0);
        u8(d, clampU8(avgHr)); u8(d, clampU8(maxHr));
        u8(d, 0); u8(d, 0);
        u16(d, 0); u16(d, 0); u16(d, 0); u16(d, 0);
        u8(d, 1); u8(d, 0);
        u16(d, 0); u16(d, 0);
        write(o, d);

        // --- lap (local 4, global 19)：单圈=整场，无 position 字段 ---
        write(o, def(4, 19, new int[][]{
            {253, 4, 0x86}, {2, 4, 0x86}, {7, 4, 0x86}, {8, 4, 0x86}, {9, 4, 0x86}, {11, 2, 0x84},
            {13, 2, 0x84}, {14, 2, 0x84}, {15, 1, 0x02}, {16, 1, 0x02}, {17, 1, 0x02}, {18, 1, 0x02},
            {19, 2, 0x84}, {20, 2, 0x84}, {21, 2, 0x84}, {22, 2, 0x84}, {32, 1, 0x02},
            {110, 2, 0x84}, {111, 2, 0x84}
        }));
        d = new ByteArrayOutputStream();
        u8(d, 0x04); u32(d, fitLast); u32(d, fit0);
        u32(d, durMs); u32(d, durMs); u32(d, 0); u16(d, clampU16(calories));
        u16(d, 0); u16(d, 0);
        u8(d, clampU8(avgHr)); u8(d, clampU8(maxHr));
        u8(d, 0); u8(d, 0);
        u16(d, 0); u16(d, 0); u16(d, 0); u16(d, 0);
        u8(d, 1);
        u16(d, 0); u16(d, 0);
        write(o, d);

        // --- activity (local 5, global 34)：buildFitBody 同款，f5=本地时间(+8h) ---
        write(o, def(5, 34, new int[][]{
            {253, 4, 0x86}, {0, 4, 0x86}, {1, 2, 0x84}, {2, 1, 0x00}, {3, 1, 0x00}, {4, 1, 0x00}, {5, 4, 0x86}
        }));
        d = new ByteArrayOutputStream();
        u8(d, 0x05); u32(d, fitLast); u32(d, durMs);
        u16(d, 1); u8(d, 1); u8(d, 1); u8(d, 0);
        u32(d, fitLocal);
        write(o, d);

        // --- record (local 6, global 20)：仅 timestamp + heart_rate，逐条心率采样，无GPS ---
        write(o, def(6, 20, new int[][]{{253, 4, 0x86}, {3, 1, 0x02}}));
        for (long[] e : hr) {
            d = new ByteArrayOutputStream();
            u8(d, 0x06); u32(d, e[0] - FIT_EPOCH_OFFSET); u8(d, clampU8((int) e[1]));
            write(o, d);
        }

        // --- event timer stop (local 1)：与开始事件成对 ---
        d = new ByteArrayOutputStream();
        u8(d, 0x01); u32(d, fitLast); u8(d, 0); u8(d, 1); u8(d, 0);
        write(o, d);

        return fitFile(o.toByteArray());
    }

    private static int clampU8(int v) {
        if (v < 0) return 0;
        return Math.min(v, 255);
    }

    private static int clampU16(int v) {
        if (v < 0) return 0;
        return Math.min(v, 65535);
    }

    private static byte[] def(int local, int global, int[][] fields) {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        u8(o, 0x40 | local);
        u8(o, 0);            // reserved
        u8(o, 0);            // little-endian
        u16(o, global);
        u8(o, fields.length);
        for (int[] f : fields) {
            u8(o, f[0]); u8(o, f[1]); u8(o, f[2]);
        }
        return o.toByteArray();
    }

    private static void write(ByteArrayOutputStream o, ByteArrayOutputStream msg) {
        byte[] b = msg.toByteArray();
        o.write(b, 0, b.length);
    }

    private static void write(ByteArrayOutputStream o, byte[] b) {
        o.write(b, 0, b.length);
    }

    private static void u8(ByteArrayOutputStream o, int v) {
        o.write(v & 0xFF);
    }

    private static void u16(ByteArrayOutputStream o, int v) {
        o.write(v & 0xFF);
        o.write((v >> 8) & 0xFF);
    }

    private static void u32(ByteArrayOutputStream o, long v) {
        o.write((int) (v & 0xFF));
        o.write((int) ((v >> 8) & 0xFF));
        o.write((int) ((v >> 16) & 0xFF));
        o.write((int) ((v >> 24) & 0xFF));
    }

    /** 14字节header + body + bodyCRC（口径同 GpxToFitConverter.buildFitFile） */
    private static byte[] fitFile(byte[] body) {
        byte[] header = new byte[14];
        header[0] = 14;
        header[1] = 0x10;
        header[2] = (byte) (2132 & 0xFF);
        header[3] = (byte) ((2132 >> 8) & 0xFF);
        header[4] = (byte) (body.length & 0xFF);
        header[5] = (byte) ((body.length >> 8) & 0xFF);
        header[6] = (byte) ((body.length >> 16) & 0xFF);
        header[7] = (byte) ((body.length >> 24) & 0xFF);
        header[8] = '.';
        header[9] = 'F';
        header[10] = 'I';
        header[11] = 'T';
        int hcrc = fitCrc(header, 0, 12);
        header[12] = (byte) (hcrc & 0xFF);
        header[13] = (byte) ((hcrc >> 8) & 0xFF);

        ByteArrayOutputStream out = new ByteArrayOutputStream();
        out.write(header, 0, header.length);
        out.write(body, 0, body.length);
        int bcrc = fitCrc(body, 0, body.length);
        u8(out, bcrc & 0xFF);
        u8(out, (bcrc >> 8) & 0xFF);
        return out.toByteArray();
    }

    private static int fitCrc(byte[] data, int start, int end) {
        int crc = 0;
        for (int i = start; i < end; i++) {
            int b = data[i] & 0xFF;
            int tmp = CRC_TABLE[crc & 0xF];
            crc = (crc >> 4) & 0x0FFF;
            crc = crc ^ tmp ^ CRC_TABLE[b & 0xF];
            tmp = CRC_TABLE[crc & 0xF];
            crc = (crc >> 4) & 0x0FFF;
            crc = crc ^ tmp ^ CRC_TABLE[(b >> 4) & 0xF];
        }
        return crc & 0xFFFF;
    }
}
