// 待真机验证
// FitDeviceFaker.swift — 佳明设备伪装 + iGPSPORT 时区偏移，FIT 字节级改写。
//
// 对照安卓：
// - FitDeviceFaker.kt（api/FitDeviceFaker.java 反编译）：manufacturer 改 1（Garmin），
//   product 改 Edge 830（3122，骑行）/ Forerunner 945（2967，非骑行）；
//   file_id（global 0）改 field 1/2，device_info（global 23）改 field 2/4；
//   改完按 headerSize + data_size 定位文件尾 CRC 重算（小端写回）。
//   没找到可改字段、解析异常时原样返回，不丢文件。门禁（体验码）在 Views 组做，本文件不管。
// - FitUtcShift.java（util/FitUtcShift.java 反编译）：只移 activity（global 34）的
//   local_timestamp（field 5）±28800 秒，其余时间戳不动；字段须 size 4、baseType 低 5 位为 6
//   （uint32），否则整文件放弃原样返回；压缩时间戳消息的定义里若含白名单字段同样放弃
//   （压缩头的时间由基准推导，单独移 local_timestamp 会自相矛盾）；改完重算文件尾 CRC。
//
// 与安卓反编译的两处有意偏差（按 FIT 规范，且与本工程 FitParser 同口径）：
// 1. 压缩时间戳消息的跳过长度 = 1 + (totalSize - timestampFieldSize)；安卓反编译里
//    FitDeviceFaker 是 totalSize + 2、FitUtcShift 是 1 + recordSize，都会错位，疑似原 bug
//    或 jadx 还原误差。错位后安卓靠“定义缺失/越界放弃”兜底，本文件直接按规范跳。
// 2. 定义消息里的开发者字段计入数据消息总长（安卓两处都没计，含开发者字段的文件会错位）。
// 另外 manufacturer/product 字段 size < 2 时不写（安卓不查 size，1 字节字段会被写穿到
// 下一个字段）；正常 file_id/device_info 这两个字段都是 uint16，不受影响。

import Foundation

// MARK: - 共用 FIT 消息遍历

/// 一条数据消息在文件中的位置与定义，供改写回调使用。
private struct FitDataMessage {
    var globalNumber: UInt16
    var bigEndian: Bool
    /// field 号 → (偏移, size)，偏移相对消息数据起点（消息头之后）。
    var fields: [Int: (offset: Int, size: Int)]
    /// 定义里的全部字段（含 baseType，FitUtcShift 校验 uint32 用）。
    var fieldList: [(number: Int, size: Int, baseType: UInt8, offset: Int)]
    /// 消息数据起点（消息头之后一字节）。
    var start: Int
}

private struct FitDefinition {
    var globalNumber: UInt16
    var bigEndian: Bool
    var fields: [Int: (offset: Int, size: Int)]
    var fieldList: [(number: Int, size: Int, baseType: UInt8, offset: Int)]
    var totalSize: Int
    var timestampFieldSize: Int
}

/// 遍历 FIT 全部数据消息。返回 false 表示文件结构走不通（定义缺失、越界、arch 非法），
/// 调用方应放弃改写、原样返回。onCompressed 在遇到压缩时间戳消息时回调其定义，
/// 返回 false 表示放弃整文件（如 FitUtcShift 的白名单放弃逻辑）。
private func walkFitMessages(
    _ data: Data,
    onCompressed: (FitDefinition) -> Bool = { _ in true },
    onMessage: (FitDataMessage) -> Void
) -> Bool {
    guard data.count >= 14 else { return false }
    let headerSize = Int(data[0])
    guard headerSize >= 12, headerSize <= data.count - 2 else { return false }
    let dataEnd = data.count - 2 // 尾 2 字节是 CRC，不进消息区
    var defs: [Int: FitDefinition] = [:]
    var pos = headerSize
    while pos < dataEnd {
        let header = data[pos]
        if header & 0x80 != 0 {
            // 压缩时间戳消息：local type 在 bit5-6，数据不含 timestamp 字段。
            let localType = Int((header >> 5) & 0x03)
            guard let def = defs[localType] else { return false }
            guard onCompressed(def) else { return false }
            pos += 1 + (def.totalSize - def.timestampFieldSize)
            guard pos <= dataEnd else { return false }
            continue
        }
        let localType = Int(header & 0x0F)
        if header & 0x40 != 0 {
            // 定义消息：reserved(1) + arch(1) + global(2) + fieldCount(1) + 每字段 3 字节
            // + 可选开发者字段（bit5 置位时 1 字节个数 + 每字段 3 字节）。
            var p = pos + 1
            guard p + 5 <= dataEnd else { return false }
            p += 1 // reserved
            let arch = data[p]; p += 1
            guard arch == 0 || arch == 1 else { return false }
            let bigEndian = arch != 0
            let globalNumber = bigEndian
                ? (UInt16(data[p]) << 8) | UInt16(data[p + 1])
                : UInt16(data[p]) | (UInt16(data[p + 1]) << 8)
            p += 2
            let fieldCount = Int(data[p]); p += 1
            var fields: [Int: (offset: Int, size: Int)] = [:]
            var fieldList: [(number: Int, size: Int, baseType: UInt8, offset: Int)] = []
            var totalSize = 0
            var tsSize = 0
            for _ in 0..<fieldCount {
                guard p + 3 <= dataEnd else { return false }
                let num = Int(data[p]), size = Int(data[p + 1]), base = data[p + 2]
                fields[num] = (offset: totalSize, size: size)
                fieldList.append((number: num, size: size, baseType: base, offset: totalSize))
                totalSize += size
                if num == 253 { tsSize = size }
                p += 3
            }
            if header & 0x20 != 0 {
                guard p + 1 <= dataEnd else { return false }
                let devCount = Int(data[p]); p += 1
                for _ in 0..<devCount {
                    guard p + 3 <= dataEnd else { return false }
                    totalSize += Int(data[p + 1]) // 开发者字段 size 计入数据总长
                    p += 3
                }
            }
            defs[localType] = FitDefinition(
                globalNumber: globalNumber, bigEndian: bigEndian, fields: fields,
                fieldList: fieldList, totalSize: totalSize, timestampFieldSize: tsSize)
            pos = p
            continue
        }
        guard let def = defs[localType] else { return false }
        let start = pos + 1
        guard start + def.totalSize <= dataEnd else { return false }
        onMessage(FitDataMessage(
            globalNumber: def.globalNumber, bigEndian: def.bigEndian,
            fields: def.fields, fieldList: def.fieldList, start: start))
        pos = start + def.totalSize
    }
    return true
}

private func readU16(_ data: Data, at: Int, bigEndian: Bool) -> UInt16 {
    guard at + 1 < data.count else { return 0 }
    return bigEndian
        ? (UInt16(data[at]) << 8) | UInt16(data[at + 1])
        : UInt16(data[at]) | (UInt16(data[at + 1]) << 8)
}

private func writeU16(_ data: inout Data, at: Int, value: UInt16, bigEndian: Bool) {
    guard at + 1 < data.count else { return }
    if bigEndian {
        data[at] = UInt8((value >> 8) & 0xFF); data[at + 1] = UInt8(value & 0xFF)
    } else {
        data[at] = UInt8(value & 0xFF); data[at + 1] = UInt8((value >> 8) & 0xFF)
    }
}

private func readU32(_ data: Data, at: Int, bigEndian: Bool) -> UInt32 {
    guard at + 3 < data.count else { return 0 }
    if bigEndian {
        return (UInt32(data[at]) << 24) | (UInt32(data[at + 1]) << 16)
            | (UInt32(data[at + 2]) << 8) | UInt32(data[at + 3])
    }
    return UInt32(data[at]) | (UInt32(data[at + 1]) << 8)
        | (UInt32(data[at + 2]) << 16) | (UInt32(data[at + 3]) << 24)
}

private func writeU32(_ data: inout Data, at: Int, value: UInt32, bigEndian: Bool) {
    guard at + 3 < data.count else { return }
    if bigEndian {
        data[at] = UInt8((value >> 24) & 0xFF); data[at + 1] = UInt8((value >> 16) & 0xFF)
        data[at + 2] = UInt8((value >> 8) & 0xFF); data[at + 3] = UInt8(value & 0xFF)
    } else {
        data[at] = UInt8(value & 0xFF); data[at + 1] = UInt8((value >> 8) & 0xFF)
        data[at + 2] = UInt8((value >> 16) & 0xFF); data[at + 3] = UInt8((value >> 24) & 0xFF)
    }
}

// MARK: - 佳明设备伪装（FitDeviceFaker.kt）

public enum FitDeviceFaker {
    public static let garminManufacturer: UInt16 = 1
    public static let garminEdge830: UInt16 = 3122
    public static let garminForerunner945: UInt16 = 2967

    /// file_id.manufacturer 是否已是佳明（1）。读不到返回 false。
    public static func isAlreadyGarmin(_ fitData: Data) -> Bool {
        var manufacturer: UInt16?
        _ = walkFitMessages(fitData) { msg in
            guard manufacturer == nil, msg.globalNumber == 0,
                  let f = msg.fields[1], f.size >= 2 else { return }
            manufacturer = readU16(fitData, at: msg.start + f.offset, bigEndian: msg.bigEndian)
        }
        return manufacturer == garminManufacturer
    }

    /// 把 FIT 伪装成佳明设备：file_id（global 0）field 1/2、device_info（global 23）
    /// field 2/4 的 manufacturer/product 改写，CRC 按安卓口径重算。
    /// - Parameters:
    ///   - isCycling: 骑行用 Edge 830，否则 Forerunner 945（productIdOverride > 0 时以它为准）。
    ///   - productIdOverride: 指定 product id，0 表示按 isCycling 选。
    /// 没找到可改字段或文件结构走不通时原样返回。
    public static func fake(_ fitData: Data, isCycling: Bool = true, productIdOverride: Int = 0) -> Data {
        let product: UInt16 = productIdOverride > 0
            ? UInt16(clamping: productIdOverride)
            : (isCycling ? garminEdge830 : garminForerunner945)
        var bytes = fitData
        var changed = false
        let ok = walkFitMessages(fitData) { msg in
            let manufacturerField: Int
            let productField: Int
            switch msg.globalNumber {
            case 0: manufacturerField = 1; productField = 2   // file_id
            case 23: manufacturerField = 2; productField = 4  // device_info
            default: return
            }
            if let f = msg.fields[manufacturerField], f.size >= 2 {
                writeU16(&bytes, at: msg.start + f.offset,
                         value: garminManufacturer, bigEndian: msg.bigEndian)
                changed = true
            }
            if let f = msg.fields[productField], f.size >= 2 {
                writeU16(&bytes, at: msg.start + f.offset,
                         value: product, bigEndian: msg.bigEndian)
                changed = true
            }
        }
        guard ok, changed else { return fitData }
        // CRC 位置按安卓口径：headerSize + data_size（文件头 offset 4 的小端 u32），
        // 对 0..<该位置重算，小端写回。位置越界就不写（安卓同样只在范围内写）。
        let headerSize = Int(bytes[0])
        let crcPos = headerSize + Int(readU32(bytes, at: 4, bigEndian: false))
        if crcPos <= bytes.count, crcPos + 2 <= bytes.count {
            let crc = FitCRC.crc16(bytes, range: 0..<crcPos)
            writeU16(&bytes, at: crcPos, value: crc, bigEndian: false)
        }
        return bytes
    }

    /// 改运动类型（FitDeviceFaker.kt setSport）：session（global 18）field 5、
    /// lap（global 19）field 1 写 1 字节 sport 值，CRC 同 fake 口径重算。
    /// 没找到字段或结构走不通时原样返回。
    public static func setSport(_ fitData: Data, sport: UInt8) -> Data {
        var bytes = fitData
        var changed = false
        let ok = walkFitMessages(fitData) { msg in
            let field: Int
            switch msg.globalNumber {
            case 18: field = 5
            case 19: field = 1
            default: return
            }
            if let f = msg.fields[field], f.size >= 1, msg.start + f.offset < bytes.count {
                bytes[msg.start + f.offset] = sport
                changed = true
            }
        }
        guard ok, changed else { return fitData }
        let headerSize = Int(bytes[0])
        let crcPos = headerSize + Int(readU32(bytes, at: 4, bigEndian: false))
        if crcPos <= bytes.count, crcPos + 2 <= bytes.count {
            let crc = FitCRC.crc16(bytes, range: 0..<crcPos)
            writeU16(&bytes, at: crcPos, value: crc, bigEndian: false)
        }
        return bytes
    }
}

// MARK: - iGPSPORT 时区偏移（FitUtcShift.java）

/// 只移 activity.local_timestamp（global 34 field 5），手动开关开时才移，
/// 不与自动补偿叠加（引擎侧保证）。与 FitParser.shiftTimestamps 不同：
/// 那个移全部 timestamp（行者 FIT 修正用），这个只移 local_timestamp 一个字段。
public enum FitUtcShift {
    public static let shift8h = 28800

    /// 把 local_timestamp 加上 seconds（±28800）。放弃条件（原样返回）：
    /// 文件太短/头非法、定义缺失或越界、arch 非法、白名单字段 size != 4 或
    /// baseType 低 5 位 != 6（uint32）、压缩时间戳消息的定义含白名单字段。
    /// 改完按文件实际末尾（count - 2）重算 CRC——安卓 FitUtcShift 同样按 length - 2
    /// 定位，与 FitDeviceFaker 按 data_size 定位不同，各按各的安卓原版。
    public static func shift(_ data: Data, bySeconds seconds: Int) -> Data {
        guard data.count >= 16, seconds != 0 else { return data }
        // 先收集白名单字段位置，全部走通才改（安卓同样先扫后改，放弃时不留半成品）。
        var targets: [(offset: Int, bigEndian: Bool)] = []
        var valid = true
        let ok = walkFitMessages(data, onCompressed: { def in
            // 压缩头放弃逻辑：定义里含 activity.local_timestamp 就整文件放弃。
            !def.fieldList.contains { def.globalNumber == 34 && $0.number == 5 }
        }, onMessage: { msg in
            guard msg.globalNumber == 34,
                  let f = msg.fieldList.first(where: { $0.number == 5 }) else { return }
            if f.size != 4 || (f.baseType & 0x1F) != 6 { valid = false; return }
            targets.append((offset: msg.start + f.offset, bigEndian: msg.bigEndian))
        })
        guard ok, valid else { return data }
        guard !targets.isEmpty else { return data }
        var bytes = data
        for t in targets {
            let cur = readU32(bytes, at: t.offset, bigEndian: t.bigEndian)
            let shifted = UInt32(bitPattern: Int32(bitPattern: cur) &+ Int32(clamping: seconds))
            writeU32(&bytes, at: t.offset, value: shifted, bigEndian: t.bigEndian)
        }
        let crcPos = bytes.count - 2
        let crc = FitCRC.crc16(bytes, range: 0..<crcPos)
        writeU16(&bytes, at: crcPos, value: crc, bigEndian: false)
        return bytes
    }

}

// MARK: - 智骑→iGPSPORT local_timestamp 补写（安卓 9.8.2 同口径）

/// 智骑 FIT 缺 activity.local_timestamp 时 iGPSPORT 显示早 8 小时。
/// 缺字段则新建：定义区加 field 5（uint32），数据区写 timestamp+28800，
/// 更新 data_size 与 CRC。已有 field 5、结构走不通、压缩头 activity 时原样返回。
public enum FitLocalTimestamp {
    public static func ensure(_ data: Data) -> Data {
        guard data.count >= 16 else { return data }
        let headerSize = Int(data[0])
        guard headerSize >= 12, headerSize <= data.count - 2 else { return data }
        let dataEnd = data.count - 2
        struct Def { var global: UInt16; var bigEndian: Bool; var fields: [(num: Int, size: Int, off: Int)]; var total: Int; var tsSize: Int; var fieldCountPos: Int; var fieldsEndPos: Int; var hasDev: Bool }
        var defs: [Int: Def] = [:]
        var inserts: [(pos: Int, bytes: [UInt8])] = []
        var countBumps: [Int] = []
        var pos = headerSize
        while pos < dataEnd {
            let header = data[pos]
            if header & 0x80 != 0 {
                let lt = Int((header >> 5) & 0x03)
                guard let def = defs[lt] else { return data }
                if def.global == 34 { return data }
                pos += 1 + (def.total - def.tsSize)
                guard pos <= dataEnd else { return data }
                continue
            }
            let lt = Int(header & 0x0F)
            if header & 0x40 != 0 {
                var p = pos + 1
                guard p + 5 <= dataEnd else { return data }
                p += 1
                let arch = data[p]; p += 1
                guard arch == 0 || arch == 1 else { return data }
                let be = arch != 0
                let global = be ? (UInt16(data[p]) << 8) | UInt16(data[p + 1])
                                : UInt16(data[p]) | (UInt16(data[p + 1]) << 8)
                p += 2
                let countPos = p
                let fc = Int(data[p]); p += 1
                var fields: [(num: Int, size: Int, off: Int)] = []
                var total = 0, tsSize = 0
                for _ in 0..<fc {
                    guard p + 3 <= dataEnd else { return data }
                    let num = Int(data[p]), size = Int(data[p + 1])
                    fields.append((num, size, total)); total += size
                    if num == 253 { tsSize = size }
                    p += 3
                }
                let fieldsEnd = p
                var hasDev = false
                if header & 0x20 != 0 {
                    hasDev = true
                    guard p + 1 <= dataEnd else { return data }
                    let dc = Int(data[p]); p += 1
                    for _ in 0..<dc {
                        guard p + 3 <= dataEnd else { return data }
                        total += Int(data[p + 1]); p += 3
                    }
                }
                defs[lt] = Def(global: global, bigEndian: be, fields: fields, total: total,
                               tsSize: tsSize, fieldCountPos: countPos, fieldsEndPos: fieldsEnd, hasDev: hasDev)
                pos = p
                continue
            }
            guard let def = defs[lt] else { return data }
            let start = pos + 1
            guard start + def.total <= dataEnd else { return data }
            if def.global == 34 {
                if def.fields.contains(where: { $0.num == 5 }) { return data }
                guard !def.hasDev,
                      let ts = def.fields.first(where: { $0.num == 253 }), ts.size == 4 else { return data }
                let tsVal = readU32(data, at: start + ts.off, bigEndian: def.bigEndian)
                let local = tsVal &+ 28800
                var vb = [UInt8](repeating: 0, count: 4)
                for i in 0..<4 {
                    vb[i] = UInt8((local >> UInt32(def.bigEndian ? (3 - i) * 8 : i * 8)) & 0xFF)
                }
                if !countBumps.contains(def.fieldCountPos) {
                    countBumps.append(def.fieldCountPos)
                    inserts.append((def.fieldsEndPos, [5, 4, 0x86]))
                }
                inserts.append((start + def.total, vb))
            }
            pos = start + def.total
        }
        guard pos == dataEnd, !inserts.isEmpty else { return data }
        var bytes = data
        for c in countBumps { bytes[c] = bytes[c] &+ 1 }
        for ins in inserts.sorted(by: { $0.pos > $1.pos }) {
            bytes.insert(contentsOf: ins.bytes, at: ins.pos)
        }
        let added = inserts.reduce(0) { $0 + $1.bytes.count }
        let oldSize = readU32(bytes, at: 4, bigEndian: false)
        writeU32(&bytes, at: 4, value: oldSize &+ UInt32(added), bigEndian: false)
        let crcPos = bytes.count - 2
        writeU16(&bytes, at: crcPos, value: FitCRC.crc16(bytes, range: 0..<crcPos), bigEndian: false)
        return bytes
    }
}
