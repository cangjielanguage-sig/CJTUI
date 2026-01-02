package acnl.terminal.core

import std.collection.ArrayList
import std.collection.HashMap

public open class TWidget <: TObject & Focusable {
    public static var RENDER: ?Render = None

    private let _rect: TRect = TRect(TPoint(0, 0), 0, 0)

    private let _border: TBorder = TBorder()
    private var _background: AnsiColor = AnsiColor.BLACK
    private var _foreground: AnsiColor = AnsiColor.WHITE
    private var shadow: Option<AnsiColor> = None //阴影色，无时表示没有阴影
    private var _caption: String = ""

    private var _visible: Bool = true
    private var _focused: Bool = false
    private var _onEnter: Option<()->Unit> = None
    private var _onExit: Option<()->Unit> = None
    private var _enabled: Bool = true
    private var _onEnabled: Option<()->Unit> = None
    private var _onDisabled: Option<()->Unit> = None
    private var _tabIndex: Int64 = 0

    private let _listeners = HashMap<String, (TEvent)->Unit>()

    private var _parent: Option<TWidget> = None
    private var _children = ArrayList<TWidget>()

    public init(col: Int64, row: Int64, width!: Int64 = 0, height!: Int64 = 0) {
        super()
        _rect.top = row
        _rect.left = col
        _rect.width = width
        _rect.height = height
    }

    public open func render(): Unit {
        if (! _visible || _rect.width == 0 || _rect.height == 0) { return }
        if (let Some(render) <- RENDER) {
            drawShadow(render)
            drawBorder(render)
            clear(render)
            for (c in _children) {  //渲染子组件
                print("${c.id} : ")
                c.render()
            }
        }
    }

    protected open func drawShadow<T>(render: T): Unit where T <: Render {
        if (let Some(color) <- shadow) {
            let rect = consoleRect
            render.setForeground(color)
            for (i in 1 .. rect.height) {
                render.write(rect.right, rect.top + i, r'▌'.toString())
            }
            render.write(rect.left + 1, rect.bottom, StringBuilder(r'▀', _rect.width - 2).toString() + r'▘'.toString())
        }
    }

    public func clear<T>(render: T): Unit where T <: Render {
        let rrect = clientRect
        render.setBackground(_background)
        render.setForeground(_foreground)
        for (i in 0 .. rrect.height) {
            render.write(consoleRect.left + rrect.left, consoleRect.top + rrect.top + i, StringBuilder(r' ', rrect.width).toString())
        }
    }

    protected open func drawBorder<T>(render: T): Unit where T <: Render {
        if (_border.style == TBorderStyle.NONE) { return }
        let cr = clientRect
        let rect = consoleRect

        let chars = _border.borderChars().toRuneArray()
        let w = min(cr.width + 2, rect.width)
        let h = min(cr.height + 2, rect.height)

        render.setBackground(_border.background)
        render.setForeground(_border.foreground)
        var t = 0
        if (rect.height > 1) {
            let buffer = Array<Rune>(w, repeat: chars[1])
            if (buffer.size > 1) { buffer[0] = chars[0] }
            if (buffer.size > 1) { buffer[buffer.size - 1] = chars[2] }
            render.write(rect.left, rect.top, String(buffer))
            t = 1
        }
        for(i in t .. h) {
            render.write(rect.left, rect.top + i, "${chars[3]}")
            render.write(rect.left + w - 1, rect.top + i, "${chars[7]}")
        }
        if (rect.height > 1) {
            let buffer = Array<Rune>(w, repeat: chars[5])
            if (buffer.size > 1) { buffer[0] = chars[4] }
            if (buffer.size > 1) { buffer[buffer.size - 1] = chars[6] }
            render.write(rect.left,  rect.top + h - 1, String(buffer))
        }
    }

    public func setShadowColor(value: AnsiColor): Unit {
        if (let Some(c) <- shadow) {
            if (c == value) { return }
        }
        shadow = value
        updated()
    }

    public mut prop visible: Bool {
        get() { _visible }
        set(v) {
            if (v == _visible) { return }
            _visible = v
            updated()
        }
    }

    public prop border: TBorder {
        get() {
            if (_border.onUpdated.isNone()) { _border.onUpdated = updated}
            _border
        }
    }

    public mut prop background: AnsiColor {
        get() { _background }
        set(v) {
            if (v == _background) { return }
            _background = v
            updated()
        }
    }

    public mut prop foreground: AnsiColor {
        get() { _foreground }
        set(v) {
            if (v == _foreground) { return }
            _foreground = v
            updated()
        }
    }


    public mut prop col: Int64 {
        get() { 
            if (_rect.onUpdated.isNone()) { _rect.onUpdated = updated}
            _rect.left
        }
        set(v) {
            _rect.left = v
        }
    }

    public mut prop row: Int64 {
        get() { 
            if (_rect.onUpdated.isNone()) { _rect.onUpdated = updated}
            _rect.top
        }
        set(v) {
            _rect.top = v
        }
    }

    public mut prop width: Int64 {
        get() { 
            if (_rect.onUpdated.isNone()) { _rect.onUpdated = updated}
            _rect.width
        }
        set(v) {
            _rect.width = v
        }
    }

    public mut prop height: Int64 {
        get() { 
            if (_rect.onUpdated.isNone()) { _rect.onUpdated = updated}
            _rect.height
        }
        set(v) {
            _rect.height = v
        }
    }

    public mut prop caption: String {
        get() { _caption }
        set(v) {
            if (_caption == v) { return }
            _caption = v
            updated()
        }
    }

    public prop clientRect: TRect {
        get() {
            let rect = consoleRect
            var (c, r, w, h) = (0, 0, rect.width, rect.height)
            if (_border.style == TBorderStyle.NONE) {
                if (shadow.isSome() && rect.width > 2 && rect.height > 2) {
                    w--
                    h-- 
                }
            } else {
                if (rect.height > 1) { //cr.height
                    h--
                    r = 1
                }
                if (rect.height > 2) { //cr.height + 1
                    h--
                    r = 1
                }
                if (rect.width > 1) { //cr.width
                    w--
                    c = 1
                }
                if (rect.width > 2) { //cr.width + 1
                    w--
                    c = 1
                }
                if (shadow.isSome() && rect.width > 2 && rect.height > 2) {
                    w--
                    h--
                }
            }
            TRect(TPoint(c, r), w, h)
        }
    }

    public prop consoleRect: TRect { //组件占用的控制台区域
        get() {
            let cr = TRect(TPoint(_rect.left, _rect.top), _rect.width, _rect.height)
            if (let Some(p) <- _parent) {
                let pcr = p.clientRect
                //widht和height不能超过父组件的客户区域
                if (cr.left + cr.width - 1 > pcr.width) {
                    cr.width = pcr.width - cr.left
                }
                if (cr.top + cr.height - 1 > pcr.height) {
                    cr.height = pcr.height - cr.top
                }
                cr.top += p.consoleRect.top + pcr.top
                cr.left += p.consoleRect.left + pcr.left
            }
            println("${cr.left} ${cr.top} ${cr.width} ${cr.height}")
            cr
        }
    }

    public open prop contentSize: TSize {
        get() {
            let cr = clientRect
            TSize(cr.width, cr.height) 
        }
    }

    //Focusable
    public mut prop onEnter: ()->Unit {
        get() { _onEnter??{=>} }
        set(v) { _onEnter = v}
    }

    public mut prop onExit: ()->Unit {
        get() { _onExit??{=>} }
        set(v) { _onExit = v}
    }

    public mut prop onEnabled: ()->Unit {
        get() { _onEnabled??{=>}}
        set(v) { _onEnabled = v}
    }

    public mut prop onDisabled: ()->Unit {
        get() { _onDisabled??{=>}}
        set(v) { _onDisabled = v}
    }


    public func setFocused(value: Bool): Unit {
        if (value == _focused) { return }
        _focused = value
        if (_focused) {
            onEnter()
        } else {
            onExit()
        }
    }

    public func setEnabled(value: Bool): Unit {
        if (value == _enabled) { return }
        _enabled = value
        if (_enabled) {
            onEnabled()
        } else {
            onDisabled()
        }
    }

    public func getTableIndex(): Int64 {
        _tabIndex
    }

    //EventProcessor
    public func notify(event: TEvent): Unit {
        _listeners[event.eventType](event)
    }

    public func addEventProcessor(event: TEvent, callback: (TEvent)->Unit): Unit {
        _listeners.add(event.eventType, callback)
    }

    public func removeEventProcessor(event: TEvent): Unit {
        _listeners.remove(event.eventType)
    }

    //Container
    public mut prop parent: Option<TWidget> {
        get() { _parent }
        set(v) {
            if (let Some(obj) <- v && let Some(p) <- _parent) {
                if (p.id == obj.id) { return }
            }
            if (let Some(p) <- this._parent) {
                p.removeChild(this)
                onUpdated = None
            }
            if(let Some(obj) <- v) {
                obj.addChild(this)
            } else {
                _parent = None
            }
        }
    }

    public func addChild(widget: TWidget): Unit {
        if (let Some(p) <- widget._parent) { 
            if (p.id == this.id) {return }
        }
        widget._parent = this
        _children.add(widget)
        updated()
    }

    public func removeChild(widget: TWidget): Unit {
        _children.removeIf({w => w.id == widget.id})
        widget._parent = None
        updated()
    }
}
                    