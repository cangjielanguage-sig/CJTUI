package acnl.terminal.widgets

import std.collection.ArrayList

import acnl.terminal.core.{TWidget, TRect, Render, TSize}

public open class TListBox <: TWidget {
    private let lines = ArrayList<String>()

    public init(col: Int64, row: Int64, width!: Int64 = 12, height!: Int64 = 2) {
        super(col, row, width: width, height: height)
    }

    public override func render(): Unit {
        if (let Some(render) <- RENDER) {
            super.render()
            if (lines.isEmpty()) { return }
            let cr = clientRect
            let rect = consoleRect
            cr.left += rect.left
            cr.top += rect.top
            for (i in 0 .. cr.height) {
                if (i >= lines.size) { break }
                let str = lines[i]
                render.write(cr.left, cr.top + i, str[0 .. min(str.size, cr.width)])
            }
        }
    }

    public func append(line: String): Unit {
        lines.add(all: line.split("\n"))
        updated()
    }

    public func remove(range: Range<Int64>): Unit {
        lines.remove(range)
        updated()
    }

    public mut prop text: String {
        get() { String.join(lines.toArray(), delimiter: "\n")}
        set(v) {
            lines.clear()
            append(v)
            updated()
        }
    }

    public prop contentSize: TSize {
        get() {
            let width = lines.iterator().fold<Int64>(0, {r, l => if (l.size > r) { l.size } else { r }})
            TSize(width, lines.size)
        }
    }
 }