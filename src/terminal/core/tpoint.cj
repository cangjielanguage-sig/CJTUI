package acnl.terminal.core

public class TPoint <: TObject & Equatable<TPoint> {
    private var _col: Int64 = 0        //xpos
    private var _row: Int64 = 0        //ypos

    public init(col: Int64, row: Int64) {
        super()
        this._col = col
        this._row = row
    }

    public operator func ==(other: TPoint): Bool {
        _col == other._col && _row == other._row
    }

    public func moveto(col: Int64, row: Int64): Unit {
        beginChange()
        this.col = col
        this.row = row
        endChange()
    }

    public mut prop col: Int64 {
        get() { _col }
        set(v) {
            if (v == _col) { return }
            _col = v
            updated()
        }
    }

    public mut prop row: Int64 {
        get() { _row }
        set(v) {
            if (v == _row) { return }
            _row = v
            updated()
        }
    }
}
