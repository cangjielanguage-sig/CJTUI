package acnl.unicode

public struct Character /*<: Hashable & Equatable<WideChar> & Comparable<WideChar> & ToString*/ {
    private var _char: Rune
    private var _width: Byte

    internal init(ch: Rune, w: Byte) {
        _char = ch
        _width = w
    }

    public init(ch: Rune) {
        _char = ch
        _width = UInt8(getDispWidth(ch))
    }

    public func toString(): String {
        _char.toString()
    }

    public prop width: Byte {
        get() { _width }
    }

    public mut prop char: Rune {
        get() { _char }
        set(v) {
            if (v != _char) {
                _char = v
                _width = UInt8(getDispWidth(v))
            }
        }
    }
}
