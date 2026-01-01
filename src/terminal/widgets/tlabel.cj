package acnl.terminal.widgets

import acnl.terminal.core.{TWidget, Render}
import acnl.terminal.core.{TBorderStyle, TRect, TSize, TAlign, TVerticalAlign}

public class TLabel <: TWidget {
    private var _text: String
    private var _align: TAlign = TAlign.LEFT
    private var _valign: TVerticalAlign = TVerticalAlign.TOP

    public init(col: Int64, row: Int64, text: String, width!: Int64 = text.size) {
        super(col, row, width: width, height: 1)
        _text = text
    }

    public override func render(): Unit {
        if (let Some(render) <- RENDER) {
            super.render()
            let client = clientRect
            let str = _text[0 .. min(_text.size, client.width)]
            render.setBackground(super.background)
            render.setForeground(super.foreground)
            let offsetY = client.top + if (client.height > contentSize.height) {
                match(_valign) {
                    case TOP    => 0
                    case MIDDLE => (client.height - contentSize.height) / 2
                    case BOTTOM => client.height - contentSize.height
                }
            } else { 0 }
            let offsetX = client.left + if (client.width > contentSize.width) {
                match(_align) {
                    case LEFT   => 0
                    case CENTER => (client.width - contentSize.width) / 2
                    case RIGHT  => client.width - contentSize.width
                }
            } else { 0 }

            render.write(consoleRect.left + offsetX, consoleRect.top + offsetY, str)
        }
    }

    public mut prop text: String {
        get() { _text }
        set(v) {
            if (v == _text) { return }
            _text = v
            updated()
        }
    }

    public mut prop align: TAlign {
        get() { _align }
        set(v) {
            if (v == _align) { return }
            _align = v
            updated()
        }
    }

    public mut prop valign: TVerticalAlign {
        get() { _valign }
        set(v) {
            if (v == _valign) { return }
            _valign = v
            updated()
        }
    }

    public prop contentSize: TSize {
        get() { TSize(_text.size, 1) }
    }
}