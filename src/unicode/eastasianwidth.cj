/*
 # EastAsianWidth-17.0.0.txt
 # Date: 2025-07-24, 00:12:54 GMT
 # © 2025 Unicode®, Inc.
 # Unicode and the Unicode Logo are registered trademarks of Unicode, Inc. in the U.S. and other countries.
 # For terms of use and license, see https://www.unicode.org/terms_of_use.html
 #
 # Unicode Character Database
 #   For documentation, see https://www.unicode.org/reports/tr44/
 #
 # East_Asian_Width Property
 #
 # This file is a normative contributory data file in the
 # Unicode Character Database.
 */
package acnl.unicode

public interface EastAsianWidth {
    func width(): Int64
}

//NEUTRAL_TABLE   中性字符码表 1个占位符，也可能是不显示的字符，如响铃符号
//HALFWIDTH_TABLE   半角字符码表 1个占位符
//AMBIGUOUS_TABLE   不定宽度码表，可能1个，也可能2个，统一按2个算
//NARROW_TABLE      窄字符码表 1个占位符

private const WIDE_AND_FULLWIDTH_TABLE: VArray<(UInt32, UInt32), $119> = [
    (0x1100, 0x115f),
    (0x11a3, 0x11a7),   //ᆣ ᆤ ᆥ ᆦ ᆧ
    (0x11fa, 0x11ff),
    (0x2329, 0x232a),   //
    (0x23f0, 0x23f0),   //⏰
//    (0x23f3, 0x23f3), //⏳
    (0x25fd, 0x25fe),
    (0x2614, 0x2615),
    (0x2648, 0x2653),
    (0x267f, 0x267f),
    (0x2693, 0x2693),
    (0x26a1, 0x26a1),
    (0x26aa, 0x26ab),
    (0x26bd, 0x26be),
    (0x26c4, 0x26c5),
    (0x26ce, 0x26ce),
    (0x26d4, 0x26d4),
    (0x26ea, 0x26ea),
    (0x26f2, 0x26f3),
    (0x26f5, 0x26f5),
    (0x26fa, 0x26fa),
    (0x26fd, 0x26fd),
    (0x2705, 0x2705),
    (0x270a, 0x270b),
    (0x2728, 0x2728),
    (0x274c, 0x274c),
    (0x274e, 0x274e),
    (0x2753, 0x2755),
    (0x2757, 0x2757),
    (0x2795, 0x2797),
    (0x27b0, 0x27b0),
    (0x27bf, 0x27bf),
    (0x2b1b, 0x2b1c),
    (0x2b50, 0x2b50),
    (0x2b55, 0x2b55),
    (0x2e80, 0x2e99),
    (0x2e9b, 0x2ef3),
    (0x2f00, 0x2fd5),
    (0x2ff0, 0x303e),       //0x3000 F
    (0x3041, 0x3096),
    (0x3099, 0x30ff),
    (0x3105, 0x312f),
    (0x3131, 0x318e),
    (0x3190, 0x31e3),
    (0x31ef, 0x321e),
    (0x3220, 0x3247),
    (0x3250, 0x4dbf),
    (0x4e00, 0xa48c),
    (0xa490, 0xa4c6),
    (0xa960, 0xa97c),
    (0xac00, 0xd7a3),
    (0xf900, 0xfaff),
    (0xfe10, 0xfe19),
    (0xfe30, 0xfe52),
    (0xfe54, 0xfe66),
    (0xfe68, 0xfe6b),
    (0xff01, 0xff60),       //F
    (0xffe0, 0xffe6),       //F
    (0x16fe0, 0x16fe4),
    (0x16ff0, 0x16ff1),
    (0x17000, 0x187f7),
    (0x18800, 0x18cd5),
    (0x18d00, 0x18d08),
    (0x1aff0, 0x1aff3),
    (0x1aff5, 0x1affb),
    (0x1affd, 0x1affe),
    (0x1b000, 0x1b122),
    (0x1b132, 0x1b132),
    (0x1b150, 0x1b152),
    (0x1b155, 0x1b155),
    (0x1b164, 0x1b167),
    (0x1b170, 0x1b2fb),
    (0x1f004, 0x1f004),
    (0x1f0cf, 0x1f0cf),
    (0x1f18e, 0x1f18e),
    (0x1f191, 0x1f19a),
    (0x1f1e6, 0x1f202),
    (0x1f210, 0x1f23b),
    (0x1f240, 0x1f248),
    (0x1f250, 0x1f251),
    (0x1f260, 0x1f265),
    (0x1f300, 0x1f320),
    (0x1f32d, 0x1f335),
    (0x1f337, 0x1f37c),
    (0x1f37e, 0x1f393),
    (0x1f3a0, 0x1f3ca),
    (0x1f3cf, 0x1f3d3),
    (0x1f3e0, 0x1f3f0),
    (0x1f3f4, 0x1f3f4),
    (0x1f3f8, 0x1f43e),
    (0x1f440, 0x1f440),
    (0x1f442, 0x1f4fc),
    (0x1f4ff, 0x1f53d),
    (0x1f54b, 0x1f54e),
    (0x1f550, 0x1f567),
    (0x1f57a, 0x1f57a),
    (0x1f595, 0x1f596),
    (0x1f5a4, 0x1f5a4),
    (0x1f5fb, 0x1f64f),
    (0x1f680, 0x1f6c5),
    (0x1f6cc, 0x1f6cc),
    (0x1f6d0, 0x1f6d2),
    (0x1f6d5, 0x1f6d7),
    (0x1f6dc, 0x1f6df),
    (0x1f6eb, 0x1f6ec),
    (0x1f6f4, 0x1f6fc),
    (0x1f7e0, 0x1f7eb),
    (0x1f7f0, 0x1f7f0),
    (0x1f90c, 0x1f93a),
    (0x1f93c, 0x1f945),
    (0x1f947, 0x1f9ff),
    (0x1fa70, 0x1fa7c),
    (0x1fa80, 0x1fa88),
    (0x1fa90, 0x1fabd),
    (0x1fabf, 0x1fac5),
    (0x1face, 0x1fadb),
    (0x1fae0, 0x1fae8),
    (0x1faf0, 0x1faf8),
    (0x20000, 0x2fffd),
    (0x30000, 0x3fffd)
]

private const ZERO_WIDTH_TABLE: VArray<(UInt32, UInt32), $2> = [
    (0x0000, 0x001F),
    (0x007F, 0x009F)
]

let _ = WIDE_AND_FULLWIDTH_TABLE
let _ = ZERO_WIDTH_TABLE

private func isDoubleWidth(value: UInt32): Bool {
    var left = 0
    var right = WIDE_AND_FULLWIDTH_TABLE.size - 1
    var notFound: Bool = true
    while (notFound && (right >= left)) {
        let center: Int64 = (left + right) / 2
        let v = WIDE_AND_FULLWIDTH_TABLE[center]
        if (value < v[0]) {
            right = center - 1
        } else if (value > v[1]) {
            left = center + 1
        } else {
            notFound = false
            break
        }
    }
    ! notFound
}

private func isZeroWidth(value: UInt32): Bool {
    var found: Bool = false
    for (i in 0 .. ZERO_WIDTH_TABLE.size) {
        let d = ZERO_WIDTH_TABLE[i]
        if (value >= d[0] && value <= d[1]) {
            found = true
            break
        }
    }
    found
}

public func getDispWidth(char : Rune): Int64 {
    let x = UInt32(char.position())
    if (isZeroWidth(x)) {
        0
    } else if (isDoubleWidth(x)) {
        2
    } else {
        1
    }
}

public func getDispWidth(text : String): Int64 {
    var width: Int64 = 0
    for (ch in text.toRuneArray()) {
        width += getDispWidth(ch)
    }
    width
}

public func getLeftByWidth(text: String, width: Int64): String {
    if (width == 0) { return "" }
    let runes = text.toRuneArray()
    var right = 0
    var cw: Int64 = 0
    while(right < runes.size - 1) {
        cw += getDispWidth(runes[right])
        if (cw > width) { break }
        right ++
    }
    let _ = cw
    String(runes[0 .. right])
}

public func getRightByWidth(text: String, width: Int64): String {
    if (width == 0) { return ""}
    let runes = text.toRuneArray()
    var left = runes.size - 1
    var cw: Int64 = 0
    while (left > 0) {
        cw += getDispWidth(runes[left])
        if (cw > width) { break }
        left --
    }
    let _ = cw
    String(runes[left .. runes.size])
}

public func getCenterByWidth(text: String, width: Int64): String {
    let lw: Int64 = (getDispWidth(text) - width) / 2
    if (lw <= 0) { 
        return text
    }

    let runes = text.toRuneArray()
    var left = 0
    var cw: Int64 = 0
    while (cw < runes.size) {
        cw += getDispWidth(runes[left])
        if (cw > lw) {
            break
        }
        left ++        
    }
    var right = left
    cw = 0
    while(right < runes.size) {
        cw += getDispWidth(runes[right])
        if (cw > width) {
            break
        }
        right ++
    }
    
    String(text.toRuneArray()[left ..= right])
    
}

extend Rune <: EastAsianWidth {
    public func width(): Int64 {
        getDispWidth(this)
    }
}

extend String <: EastAsianWidth {
    public func width(): Int64 {
        getDispWidth(this)
    }
}