package acnl.terminal.core

public struct TSize <: Equatable<TSize> & Less<TSize> & Greater<TSize> & ToString {
    public var width: Int64
    public var height: Int64

    public init(w: Int64, h: Int64) {
        width = w
        height = h
    }

    public operator func ==(ot: TSize): Bool {
        width == ot.width && height == ot.height
    }

    public operator func <(ot: TSize): Bool {
        width < ot.width && height < ot.height
    }

    public operator func >(ot: TSize): Bool {
        width > ot.width && height > ot.height
    }

    public func toString(): String {
        width.toString() + "," + height.toString()
    }
}