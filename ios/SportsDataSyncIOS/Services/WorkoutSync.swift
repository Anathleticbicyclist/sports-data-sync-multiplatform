// 待真机验证
// ICU 课表推送引擎 — 对照安卓 9.6.8 反编译 WorkoutSyncEngine.java /
// IntervalsIcuApi.java / IgpsportApi.java / BrytonApi.java / BrytonFitEncoder.java 移植。
//
// 流程：Intervals.icu 拉日历课表（events，category==WORKOUT 且 workout_doc 非空）
//   → 只推骑行类型 → 去重（键 icu_{eventId}，MD5(workout_doc JSON) 哈希，
//     UserDefaults workout_synced_ids_v1 / workout_hashes_v1；同哈希跳过，哈希变重推，
//     force 忽略记忆）→ 逐目标推送：
//   - iGPSPORT 国内/国际：EditCustomWorkOut JSON（步映射见 buildIgpsportBody/mapStep，
//     原样移植 WorkoutSyncEngine.java:1058-1275）；
//   - 百锐腾：workout_doc 编码 FIT workout（mesg 26/27，BrytonFitEncoder 原样移植，
//     见文件下半部）后 POST /workout/upload/{userId}（BrytonAPI.uploadWorkout）；
//   - 迈金/智骑：9.7.5 安卓课表端点本地无证据，不编造新端点——用同一份课表 FIT 经
//     现有 MageneAPI/ThinkRiderAPI 的 uploadActivity 上传（PlatformRegistry 取实例），
//     待真机验证（平台是否把 workout FIT 当课表收、还是当活动收，未知）。
// 去重记录：每条课表任一目标成功才记（修安卓误记坑：安卓无目标/全失败也 onSynced）。
// 计数口径同安卓：listed=拉到的 WORKOUT 数；uploaded/failed/noSteps 按“课表×目标”
//   逐次计；skipped 按课表计（非骑行、已推且未变）。
// FTP：从 workout_doc 的 ftp 取，无则 0（功率步无 FTP 时不带功率目标，退心率，安卓同款）。

import CryptoKit
import Foundation

struct WorkoutSyncResult {
    var listed: Int = 0
    var uploaded: Int = 0
    var skipped: Int = 0
    var failed: Int = 0
    var noSteps: Int = 0
}

/// Intervals.icu 日历课表一条（安卓 IntervalsIcuApi.CalendarWorkout）。
struct IcuCalendarWorkout {
    var eventId: String
    var name: String
    var description: String
    var activityType: String
    /// workout_doc 原始 JSON 对象（steps/ftp/max_hr/duration 等）。
    var workoutDoc: [String: Any]
}

enum WorkoutSync {
    /// 只推骑行类型（安卓 CYCLING_TYPES 原样）。
    private static let cyclingTypes: Set<String> = [
        "Ride", "MountainBikeRide", "GravelRide", "VirtualRide", "EBikeRide",
        "EMountainBikeRide", "TrackRide", "Cyclocross", "Handcycle", "Velomobile",
    ]
    private static let supportedTargets: Set<DataSource> = [
        .igpsport, .igpsportIntl, .bryton, .magene, .thinkRider,
    ]
    private static let syncedIdsKey = "workout_synced_ids_v1"
    private static let hashesKey = "workout_hashes_v1"

    static func sync(
        targets: [DataSource],
        historyDays: Int,
        futureDays: Int,
        force: Bool,
        log: @escaping (String) -> Void
    ) async -> WorkoutSyncResult {
        var result = WorkoutSyncResult()

        // 目标过滤：不支持的 log 跳过；重复目标只推一次。
        var effectiveTargets: [DataSource] = []
        for target in targets {
            guard supportedTargets.contains(target) else {
                log("↷ 跳过目标 \(target.displayName)（课表推送只支持 iGPSPORT/百锐腾/迈金/智骑）")
                continue
            }
            if !effectiveTargets.contains(target) { effectiveTargets.append(target) }
        }
        guard !effectiveTargets.isEmpty else {
            log("❌ 没有可推送的课表目标")
            return result
        }

        let workouts: [IcuCalendarWorkout]
        do {
            workouts = try await IntervalsIcuAPI().fetchWorkouts(
                historyDays: historyDays, futureDays: futureDays)
        } catch {
            log("❌ 拉取 ICU 课表失败：\(error.localizedDescription)")
            result.failed += 1
            return result
        }
        result.listed = workouts.count
        log("📋 ICU 日历共 \(workouts.count) 个 WORKOUT")

        let defaults = UserDefaults.standard
        var syncedIds = Set(defaults.stringArray(forKey: syncedIdsKey) ?? [])
        var hashes = defaults.dictionary(forKey: hashesKey) as? [String: String] ?? [:]

        for workout in workouts {
            guard cyclingTypes.contains(workout.activityType) else {
                log("↷ 跳过 \(workout.name)（非骑行类型: \(workout.activityType)）")
                result.skipped += 1
                continue
            }
            let key = "icu_\(workout.eventId)"
            let hash = contentHash(workout.workoutDoc)
            if !force, syncedIds.contains(key), hashes[key] == hash {
                log("⏭️ \(workout.name)（已推过且未变，跳过）")
                result.skipped += 1
                continue
            }
            if syncedIds.contains(key), hashes[key] != hash {
                log("🔄 \(workout.name)（内容已修改，重新上传）")
            }
            let ftp = optInt(workout.workoutDoc, "ftp")

            var anySuccess = false
            for target in effectiveTargets {
                do {
                    let pushed = try await push(
                        workout, to: target, ftp: ftp, log: log)
                    if pushed {
                        result.uploaded += 1
                        anySuccess = true
                    } else {
                        result.noSteps += 1
                    }
                } catch {
                    result.failed += 1
                    log("❌ [\(target.displayName)] \(workout.name)：\(error.localizedDescription)")
                }
            }
            // 任一目标成功才记去重；全失败/无步骤不记，下次还会再试。
            if anySuccess {
                syncedIds.insert(key)
                hashes[key] = hash
                defaults.set(Array(syncedIds), forKey: syncedIdsKey)
                defaults.set(hashes, forKey: hashesKey)
            }
        }
        return result
    }

    /// 推一条课表到一个目标。返回 true=已上传，false=无有效步骤（noSteps）。
    private static func push(
        _ workout: IcuCalendarWorkout, to target: DataSource, ftp: Int,
        log: (String) -> Void
    ) async throws -> Bool {
        switch target {
        case .igpsport, .igpsportIntl:
            guard let body = buildIgpsportBody(
                name: workout.name, description: workout.description,
                doc: workout.workoutDoc, ftp: ftp) else {
                log("⚠️ [\(target.displayName)] \(workout.name) 没有有效步骤，跳过")
                return false
            }
            log("📤 [\(target.displayName)] \(workout.name) ...")
            let workoutId: Int
            if target == .igpsport {
                workoutId = try await IgpsportAPI().uploadCustomWorkout(body: body)
            } else {
                workoutId = try await IgpsportIntlAPI().uploadCustomWorkout(body: body)
            }
            log("✅ [\(target.displayName)] \(workout.name) (\(workoutId))")
            return true

        case .bryton:
            guard let fit = BrytonFitEncoder.encode(
                name: workout.name, doc: workout.workoutDoc) else {
                log("⚠️ [百锐腾] \(workout.name) 没有有效步骤，跳过")
                return false
            }
            log("📤 [百锐腾] \(workout.name) (\(fit.count)B) ...")
            try await BrytonAPI().uploadWorkout(name: workout.name, fitData: fit)
            log("✅ [百锐腾] \(workout.name)")
            return true

        case .magene, .thinkRider:
            // 待真机验证：9.7.5 安卓课表端点本地无证据，不编造新端点；
            // 先用课表 FIT 经现有 uploadActivity 上传，平台如何处理未知。
            guard let fit = BrytonFitEncoder.encode(
                name: workout.name, doc: workout.workoutDoc) else {
                log("⚠️ [\(target.displayName)] \(workout.name) 没有有效步骤，跳过")
                return false
            }
            guard let platform = PlatformRegistry.platform(for: target) else {
                throw PlatformError.unsupported("\(target.displayName) 平台未接线")
            }
            log("📤 [\(target.displayName)] \(workout.name) (\(fit.count)B，课表 FIT 经活动上传，待真机验证) ...")
            let fileName = workoutFileName(workout.name)
            let record = ActivityRecord(
                id: "icu_\(workout.eventId)",
                source: .intervalsIcu,
                title: workout.name,
                startDate: Date(),
                distanceMeters: 0,
                durationSeconds: Double(optInt(workout.workoutDoc, "duration")),
                elevationGainMeters: 0,
                sportType: "cycling",
                remoteId: workout.eventId,
                fileName: fileName
            )
            try await platform.uploadActivity(data: fit, fileName: fileName, activity: record)
            log("✅ [\(target.displayName)] \(workout.name)（待真机验证是否落为课表）")
            return true

        default:
            log("↷ 跳过目标 \(target.displayName)（课表推送不支持）")
            return false
        }
    }

    /// MD5(workout_doc JSON)：键排序序列化，保证同内容同哈希。
    private static func contentHash(_ doc: [String: Any]) -> String {
        guard let data = try? JSONSerialization.data(
            withJSONObject: doc, options: [.sortedKeys]) else { return "" }
        return Insecure.MD5.hash(data: data)
            .map { String(format: "%02x", $0) }.joined()
    }

    /// 安卓百锐腾课表文件名：名字取前 20 字符，非字母数字换下划线 + .fit。
    private static func workoutFileName(_ name: String) -> String {
        let base = String(name.prefix(20)).map { ch -> Character in
            (ch.isASCII && (ch.isLetter || ch.isNumber)) ? ch : "_"
        }
        return String(base) + ".fit"
    }

    // MARK: - iGPSPORT 课表体（WorkoutSyncEngine.java:1058-1275 原样移植）

    /// {"data":{title≤64,description≤500,totalTime,workoutType:"bike",
    ///  sportBigType:1,allowDeletion:true,structure:[steps]}}；无步骤返回 nil。
    private static func buildIgpsportBody(
        name: String, description: String, doc: [String: Any], ftp: Int
    ) -> Data? {
        guard let rawSteps = doc["steps"] as? [[String: Any]] else { return nil }
        var structure: [[String: Any]] = []
        for (index, step) in rawSteps.enumerated() {
            if let mapped = mapIgpsportStep(step, index: index + 1, ftp: ftp) {
                structure.append(mapped)
            }
        }
        guard !structure.isEmpty else { return nil }
        let data: [String: Any] = [
            "title": String(name.prefix(64)),
            "description": String(description.prefix(500)),
            "totalTime": optInt(doc, "duration"),
            "workoutType": "bike",
            "sportBigType": 1,
            "allowDeletion": true,
            "structure": structure,
        ]
        return try? JSONSerialization.data(withJSONObject: ["data": data])
    }

    private static func mapIgpsportStep(
        _ step: [String: Any], index: Int, ftp: Int
    ) -> [String: Any]? {
        let reps = optInt(step, "reps")
        if reps > 0, let subSteps = step["steps"] as? [[String: Any]],
           !subSteps.isEmpty {
            var mappedSubs: [[String: Any]] = []
            for (i, sub) in subSteps.enumerated() {
                if let mapped = mapIgpsportStep(sub, index: i + 1, ftp: ftp) {
                    mappedSubs.append(mapped)
                }
            }
            guard !mappedSubs.isEmpty else { return nil }
            return [
                "type": "Repetition",
                "name": igpsportStepName(step, index: index),
                "uuid": UUID().uuidString,
                "intensityClass": "Active",
                "openDuration": "false",
                "length": ["unit": "Repetition", "value": reps],
                "steps": mappedSubs,
            ]
        }
        let untilLapPress = optBool(step, "until_lap_press")
        var out: [String: Any] = [
            "type": "Step",
            "name": igpsportStepName(step, index: index),
            "uuid": UUID().uuidString,
            "intensityClass": igpsportIntensityClass(step),
            "openDuration": untilLapPress ? "true" : "false",
        ]
        if !untilLapPress {
            let duration = optInt(step, "duration")
            guard duration > 0 else { return nil }
            out["length"] = ["unit": "Second", "value": duration]
        }
        if let power = mapIgpsportPower(step, ftp: ftp) {
            out["intensityTarget"] = power
        } else if let hr = mapIgpsportHr(step) {
            out["intensityTarget"] = hr
        }
        if let cadence = mapIgpsportCadence(step) {
            out["cadenceTarget"] = cadence
        }
        return out
    }

    private static func igpsportStepName(_ step: [String: Any], index: Int) -> String {
        let text = optString(step, "text")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return text.isEmpty ? "Step \(index)" : String(text.prefix(64))
    }

    private static func igpsportIntensityClass(_ step: [String: Any]) -> String {
        if optBool(step, "warmup") { return "WarmUp" }
        if optBool(step, "cooldown") { return "CoolDown" }
        switch optString(step, "intensity").lowercased() {
        case "recovery", "rest": return "Rest"
        case "warmup": return "WarmUp"
        case "cooldown": return "CoolDown"
        default: return "Active"
        }
    }

    /// 功率：power/_power 的 start/end/value 是 %FTP，需 ftp>0 才换算成瓦。
    private static func mapIgpsportPower(_ step: [String: Any], ftp: Int) -> [String: Any]? {
        guard ftp > 0 else { return nil }
        guard let power = (step["power"] as? [String: Any])
            ?? (step["_power"] as? [String: Any]) else { return nil }
        guard let (low, high) = startEnd(power) else { return nil }
        return [
            "unit": "Power",
            "minValue": Int(low * Double(ftp) / 100),
            "maxValue": Int(high * Double(ftp) / 100),
        ]
    }

    private static func mapIgpsportHr(_ step: [String: Any]) -> [String: Any]? {
        guard let hr = step["heartrate"] as? [String: Any],
              let (low, high) = startEnd(hr) else { return nil }
        return ["unit": "HeartRate", "minValue": Int(low), "maxValue": Int(high)]
    }

    private static func mapIgpsportCadence(_ step: [String: Any]) -> [String: Any]? {
        guard let cadence = step["cadence"] as? [String: Any] else { return nil }
        var low = optDouble(cadence, "start")
        var high = optDouble(cadence, "end")
        let value = optDouble(cadence, "value")
        if low == nil { low = value }
        if high != nil { /* 安卓：end 非空时 max 取 end */ } else { high = value }
        guard low != nil || high != nil else { return nil }
        let minValue = low ?? high!
        let maxValue = high ?? low!
        return ["unit": "Cadence", "minValue": Int(minValue), "maxValue": Int(maxValue)]
    }

    /// start/end/value 三选：start 缺取 value，end 缺取 value，仍缺互相补。
    private static func startEnd(_ dict: [String: Any]) -> (Double, Double)? {
        let value = optDouble(dict, "value")
        var start = optDouble(dict, "start") ?? value
        var end = optDouble(dict, "end") ?? value
        if start == nil, end == nil { return nil }
        if start == nil { start = end }
        if end == nil { end = start }
        return (start!, end!)
    }
}

// MARK: - workout_doc JSON 小工具（安卓 optInt/optDouble/optBoolean/optString 口径）

private func optInt(_ dict: [String: Any], _ key: String) -> Int {
    if let n = dict[key] as? NSNumber { return n.intValue }
    if let s = dict[key] as? String { return Int(s) ?? 0 }
    return 0
}

private func optDouble(_ dict: [String: Any], _ key: String) -> Double? {
    if let n = dict[key] as? NSNumber { return n.doubleValue }
    if let s = dict[key] as? String { return Double(s) }
    return nil
}

private func optBool(_ dict: [String: Any], _ key: String) -> Bool {
    if let b = dict[key] as? Bool { return b }
    if let s = dict[key] as? String { return s.lowercased() == "true" }
    return false
}

private func optString(_ dict: [String: Any], _ key: String) -> String {
    if let s = dict[key] as? String { return s }
    if let n = dict[key] as? NSNumber { return n.stringValue }
    return ""
}

// MARK: - 课表 FIT 编码（BrytonFitEncoder.java 原样移植）

/// workout_doc → FIT workout 文件（file_id mesg 0 / workout mesg 26 /
/// workout_step mesg 27）。百锐腾、迈金、智骑共用同一份编码。
enum BrytonFitEncoder {
    private static let brytonOffset = 100000
    private static let targetOpen = 0
    private static let targetFtpCustom = 245
    private static let targetMhrCustom = 249

    private struct Step {
        var index: Int
        var name: String
        var durationType: Int
        var durationValue: Int
        var targetType: Int
        var targetValue: Int
        var customLow: Int
        var customHigh: Int
    }

    private struct FieldDef {
        var defNum: Int
        var size: Int
        var baseType: Int
    }

    /// 无 steps 或展开后为空返回 nil（安卓同款）。
    static func encode(name: String, doc: [String: Any]) -> Data? {
        guard let raw = doc["steps"] as? [[String: Any]] else { return nil }
        let ftp = optDouble(doc, "ftp") ?? 0
        let maxHr = optDouble(doc, "max_hr") ?? 0
        var steps: [Step] = []
        for step in raw { processStep(&steps, step, ftp: ftp, maxHr: maxHr) }
        guard !steps.isEmpty else { return nil }

        var body = Data()
        // file_id：type=5(workout) manufacturer=895(百锐腾) serial=255 time_created=now
        writeDef(&body, localType: 0, mesgNum: 0, fields: [
            FieldDef(defNum: 0, size: 1, baseType: 0),
            FieldDef(defNum: 1, size: 2, baseType: 132),
            FieldDef(defNum: 3, size: 4, baseType: 134),
            FieldDef(defNum: 4, size: 4, baseType: 134),
        ])
        writeRecord(&body, localType: 0) { buf in
            buf.appendU8(5)
            buf.appendU16(895)
            buf.appendU32(255)
            buf.appendU32(Int(Date().timeIntervalSince1970))
        }
        // workout：sport=2(cycling) num_valid_steps wkt_name(≤16 字符)
        writeDef(&body, localType: 1, mesgNum: 26, fields: [
            FieldDef(defNum: 4, size: 1, baseType: 0),
            FieldDef(defNum: 5, size: 2, baseType: 132),
            FieldDef(defNum: 6, size: 1, baseType: 1),
        ])
        writeRecord(&body, localType: 1) { buf in
            buf.appendU8(2)
            buf.appendU16(steps.count)
            buf.appendString(String(name.prefix(16)))
        }
        // workout_step：message_index wkt_step_name duration_type duration_value
        //               target_type target_value custom_target_value_low/high
        writeDef(&body, localType: 2, mesgNum: 27, fields: [
            FieldDef(defNum: 254, size: 1, baseType: 0),
            FieldDef(defNum: 0, size: 1, baseType: 1),
            FieldDef(defNum: 1, size: 1, baseType: 0),
            FieldDef(defNum: 2, size: 4, baseType: 134),
            FieldDef(defNum: 3, size: 1, baseType: 0),
            FieldDef(defNum: 4, size: 2, baseType: 132),
            FieldDef(defNum: 5, size: 2, baseType: 132),
            FieldDef(defNum: 6, size: 2, baseType: 132),
        ])
        for step in steps {
            writeRecord(&body, localType: 2) { buf in
                buf.appendU8(step.index)
                buf.appendString(String(step.name.prefix(16)))
                buf.appendU8(step.durationType)
                buf.appendU32(step.durationValue)
                buf.appendU8(step.targetType) // 安卓 writeS8，245/249 按字节截断
                buf.appendU16(step.targetValue)
                buf.appendU16(step.customLow)
                buf.appendU16(step.customHigh)
            }
        }
        return buildFitHeader(dataSize: body.count) + body
    }

    /// 重复组展开：子步依次排开，末尾加 Repeat 步（duration_type=28
    /// until_repeat，duration_value=组首步下标，target_value=reps）。
    private static func processStep(
        _ list: inout [Step], _ step: [String: Any], ftp: Double, maxHr: Double
    ) {
        let reps = optInt(step, "reps")
        if reps > 0, let subs = step["steps"] as? [[String: Any]], !subs.isEmpty {
            let startIndex = list.count
            for sub in subs { processStep(&list, sub, ftp: ftp, maxHr: maxHr) }
            guard list.count > startIndex else { return }
            list.append(Step(
                index: list.count, name: "Repeat", durationType: 28,
                durationValue: startIndex, targetType: targetOpen,
                targetValue: reps, customLow: 0, customHigh: 0))
            return
        }
        list.append(mapStep(step, index: list.count, ftp: ftp, maxHr: maxHr))
    }

    private static func mapStep(
        _ step: [String: Any], index: Int, ftp: Double, maxHr: Double
    ) -> Step {
        var name = optString(step, "text")
        if name.isEmpty {
            switch optString(step, "intensity").lowercased() {
            case "recovery", "rest": name = "Recovery"
            case "warmup": name = "Warm Up"
            case "cooldown": name = "Cool Down"
            default: name = "Work"
            }
        }
        let untilLapPress = optBool(step, "until_lap_press")
        let duration = optInt(step, "duration")

        var targetType = targetOpen
        var customLow = 0
        var customHigh = 0
        // 功率优先：power(units=%ftp) 直接用百分比；否则 _power(瓦) 按 ftp 换百分比。
        // custom 值 = 百分比 + 100000（百锐腾偏移，写 U16 时截断，安卓同款）。
        if let power = step["power"] as? [String: Any], ftp > 0,
           optString(power, "units").lowercased() == "%ftp" {
            var low = optInt(power, "start") != 0 || power["start"] != nil
                ? optInt(power, "start") : optInt(power, "value")
            var high = power["end"] != nil ? optInt(power, "end") : optInt(power, "value")
            if low > high { swap(&low, &high) }
            customLow = low + brytonOffset
            customHigh = high + brytonOffset
            targetType = targetFtpCustom
        } else if let power = step["_power"] as? [String: Any], ftp > 0 {
            let start = optDouble(power, "start") ?? optDouble(power, "value") ?? 0
            let end = optDouble(power, "end") ?? optDouble(power, "value") ?? 0
            if start > 0, end > 0 {
                customLow = Int((start / ftp * 100).rounded()) + brytonOffset
                customHigh = Int((end / ftp * 100).rounded()) + brytonOffset
                targetType = targetFtpCustom
            }
        }
        // 无功率目标时退心率：_hr(次/分) 按 max_hr 换百分比。
        if targetType == targetOpen, maxHr > 0,
           let hr = step["_hr"] as? [String: Any] {
            let start = optDouble(hr, "start") ?? optDouble(hr, "value") ?? 0
            let end = optDouble(hr, "end") ?? optDouble(hr, "value") ?? 0
            if start > 0, end > 0 {
                customLow = Int((start / maxHr * 100).rounded()) + brytonOffset
                customHigh = Int((end / maxHr * 100).rounded()) + brytonOffset
                targetType = targetMhrCustom
            }
        }
        return Step(
            index: index,
            name: String(name.prefix(16)),
            durationType: untilLapPress ? 1 : 0,
            durationValue: untilLapPress ? 0 : duration * 1000,
            targetType: targetType,
            targetValue: 0,
            customLow: customLow,
            customHigh: customHigh)
    }

    // MARK: FIT 字节写入（小端；安卓 writeDef/writeRecord/buildFitHeader）

    private static func writeDef(
        _ body: inout Data, localType: Int, mesgNum: Int, fields: [FieldDef]
    ) {
        body.appendU8(localType | 64)
        body.appendU8(0) // reserved
        body.appendU8(0) // architecture: little endian
        body.appendU16(mesgNum)
        body.appendU8(fields.count)
        for field in fields {
            body.appendU8(field.defNum)
            body.appendU8(field.size)
            body.appendU8(field.baseType)
        }
    }

    private static func writeRecord(
        _ body: inout Data, localType: Int, write: (inout Data) -> Void
    ) {
        body.appendU8(localType)
        var record = Data()
        write(&record)
        body.append(record)
    }

    /// 14 字节头：headerSize=14 protocol=32 profile=100 dataSize ".FIT" headerCRC=0。
    private static func buildFitHeader(dataSize: Int) -> Data {
        var header = Data()
        header.appendU8(14)
        header.appendU8(32)
        header.appendU16(100)
        header.appendU32(dataSize)
        header.append(Data(".FIT".utf8))
        header.appendU16(0)
        return header
    }
}

private extension Data {
    mutating func appendU8(_ value: Int) {
        append(UInt8(truncatingIfNeeded: value))
    }

    mutating func appendU16(_ value: Int) {
        let v = UInt16(truncatingIfNeeded: value)
        append(UInt8(v & 0xFF))
        append(UInt8((v >> 8) & 0xFF))
    }

    mutating func appendU32(_ value: Int) {
        let v = UInt32(truncatingIfNeeded: value)
        append(UInt8(v & 0xFF))
        append(UInt8((v >> 8) & 0xFF))
        append(UInt8((v >> 16) & 0xFF))
        append(UInt8((v >> 24) & 0xFF))
    }

    /// FIT 字符串：UTF-8 字节 + NUL 结尾（定义里 size=1，安卓同款写法）。
    mutating func appendString(_ string: String) {
        append(Data(string.utf8))
        append(UInt8(0))
    }
}
