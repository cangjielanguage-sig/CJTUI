package acnl.terminal.core

import std.collection.ArrayList


//组件容器类

public open class TComponent <: TWidget {
    private let _children = ArrayList<TWidget>()
    private var _actived: Int64 = -1

    public init(col: Int64, row: Int64, width!: Int64 = 0, height!: Int64 = 0) {
        super(col, row, width: width, height: height)
    }

    public open func drawClient<T>(rect: TRect, render: T): Unit where T <: Render {
        super.drawClient(rect, render)
        for (c in _children) {
            c.render()
        }
    }

    public func contains(widget: TWidget): Int64 {
        var idx: Int64 = -1
        for(i in 0 .. _children.size) {
            if (widget.id == _children[i].id) {
                idx = i
                break
            }
        }
        idx
    }

    public func add(widget: TWidget): Unit {
        let idx = contains(widget)
        if (idx >= 0) { return }
        _children.add(widget)
        widget.setOwner(this)
    }

    public func remove(widget: TWidget): Unit {
        let idx = contains(widget)
        if (idx >= 0) {
            _children.remove(at: idx)
            widget.setOwner(None)
            updated()
        }
    }

    public open func setFocused(value: Bool): Unit {
        if (value) {
            var idx = -1
            for (i in 0 .. _children.size) {
                if (_children[i].tabIndex == _actived + 1) {
                    idx = i
                    break
                }
            }
            _actived = idx
            if (_actived >= 0) {
                _children[_actived].setFocused(true)
            } else if (let Some(obj) <- getOwner()) {
                obj.setFocused(false)
            }
        } else {
            super.setFocused(false)
        }
    }
}