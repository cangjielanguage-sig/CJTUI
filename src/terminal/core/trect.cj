package acnl.terminal.core


public class TRect <: TObject {
    private let pos: TPoint
    private var _width: Int64 = 0
    private var _height: Int64 = 0

    public init(lt: TPoint, br: TPoint) {
        let (lcol, rcol) = if (lt.col > br.col) {
            (br.col, lt.col)
        } else {
            (lt.col, br.col)
        }

        let (lrow, rrow) = if (lt.row > br.row) {
            (br.row, lt.row)
        } else {
            (lt.row, br.row)
        }

        pos = TPoint(lcol, lrow)
        _width = rrow - lrow
        _height = rcol - lrow
    }

    public init(lt: TPoint, width: Int64, height: Int64) {
        pos = TPoint(lt.col, lt.row)
        _width = width
        _height = height
    }

    public mut prop left: Int64 {
        get() { pos.col }
        set(v) {
            if (v == pos.col) { return }
            pos.col = v
            updated()
        }
    }

    public mut prop top: Int64 {
        get() { pos.row }
        set(v) {
            if (v == pos.row) { return }
            pos.row = v
            updated()
        }
    }

    public mut prop width: Int64 {
        get() { _width }
        set(v) {
            if (v == _width) { return }
            _width = v
            updated()
        }
    }

    public mut prop height: Int64 {
        get() { _height }
        set(v) {
            if (v == _height) { return }
            _height = v
            updated()
        }
    }

    public mut prop right: Int64 {
        get() { pos.col + _width - 1}
        set(v) {
            if (v == pos.col + _width - 1) { return }
            if (v < pos.col) {
                _width = pos.col - v + 1
                pos.row = v
            } else {
                _width = v - pos.col + 1
            }
            updated()
        }
    }

    public mut prop bottom: Int64 {
        get() { pos.row + _height - 1}
        set(v) {
            if (v == pos.row + _height - 1) { return }
            if (v < pos.row) {
                _height = pos.row - v + 1
                pos.row = v
            } else {
                _height = v - pos.row + 1
            }
            updated()
        }
    }
}