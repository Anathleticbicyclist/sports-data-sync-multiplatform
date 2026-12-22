package com.jichi.ob.api;

/**
 * v9.8.4: 咕咚 extra 组合编码桥类（独立编译入 classes6.dex，不手改大方法）。
 *
 * 背景：fetchActivities 曾把 route_id 存入 extra 后又被 is_in_room 标记覆盖，
 *      下载端 record.extra ?: record.id 拿到数字 log_id，get_single_log 返回空 data，
 *      buildGpx 生成 277 字节空 GPX 流向迈金/佳明/iGPSPORT。
 * 方案：extra 组合编码「route_id|room」（室内）或「route_id」（户外）；
 *      下载解析取 route_id 段；旧缓存 "room"/空 无法自救时抛明确错误，靠重新拉列表恢复。
 * 兼容：isRoom 同时识别旧值 "room" 与新值 "…|room"。
 */
public final class CodoonExtraCodec {

    private CodoonExtraCodec() {
    }

    /** 列表侧编码：is_in_room==1 → "route_id|room"，否则 "route_id"（route_id 永不为空，列表已过滤） */
    public static String encode(String routeId, int isInRoom) {
        if (routeId == null) {
            return null;
        }
        return isInRoom == 1 ? routeId + "|room" : routeId;
    }

    /** 下载侧解码：取 route_id 段。
     *  旧缓存 "room"（有标记无 route_id）→ 抛室内拦截；
     *  空值（旧缓存 extra 为空）→ 抛明确错误提示刷新列表；
     *  其余（"route_id|room" / "route_id" / 原样 UUID）→ 返回 route_id 段。 */
    public static String routeId(String raw) {
        if (raw == null || raw.length() == 0) {
            throw new IllegalStateException("咕咚记录缺少轨迹ID，请刷新列表后重试");
        }
        if ("room".equals(raw)) {
            throw new IllegalStateException("咕咚室内运动无GPS轨迹，无法下载");
        }
        int i = raw.indexOf('|');
        String rid = i >= 0 ? raw.substring(0, i) : raw;
        if (rid.length() == 0) {
            throw new IllegalStateException("咕咚记录缺少轨迹ID，请刷新列表后重试");
        }
        return rid;
    }

    /** 室内标记判断：兼容旧值 "room" 与新值 "…|room"（MergeFragment 列表 🏠 用） */
    public static boolean isRoom(String raw) {
        if (raw == null) {
            return false;
        }
        return "room".equals(raw) || raw.endsWith("|room");
    }

    /** 空轨迹拦截：点数>0 放行；否则按室内/详情为空分别抛错，不生成空 GPX、不上传 */
    public static void requireNotEmpty(int points, String rawExtra) {
        if (points > 0) {
            return;
        }
        if (isRoom(rawExtra)) {
            throw new IllegalStateException("咕咚室内运动无GPS轨迹，无法下载");
        }
        throw new IllegalStateException("咕咚详情无轨迹点，已拦截空GPX");
    }
}
