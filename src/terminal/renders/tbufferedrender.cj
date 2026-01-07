package acnl.terminal.renders

import std.collection.HashSet

import acnl.terminal.core.Render
import acnl.terminal.core.{AnsiColor, AnsiTextStyle, AnsiConsole}
import acnl.terminal.core.{TPoint, TRect, TSize}
import acnl.unicode.{getDispWidth}

private struct PlaceHolder <: Equatable<PlaceHolder> {
    var foreground: Option<AnsiColor> = None
    var background: Option<AnsiColor> = None
    let styles = HashSet<AnsiTextStyle>()
    var char: Rune
    public init(ch: Rune, colors!: (fg: ?AnsiColor, bg: ?AnsiColor) = (None, None), styles!: HashSet<AnsiTextStyle> = HashSet<AnsiTextStyle>()) {
        char = ch
        foreground = colors[0]
        background = colors[1]
        this.styles.add(all: styles)
    }

    public operator func ==(ot: PlaceHolder): Bool {
        char == ot.char && foreground == ot.foreground && background == ot.background && styles == ot.styles
    }
}

private class ConsoleBuffer <: Equatable<ConsoleBuffer> {
    private var size = TSize(0, 0)
    private var buffer = Array<Array<PlaceHolder>>()
    private var row = 0
    private var col = 0

    public init() {
        //do nothing
    }

    public init(cols: Int64, rows: Int64) {
        size = TSize(cols, rows)
        buffer = Array<Array<PlaceHolder>>(rows, {_ => Array<PlaceHolder>(cols, {_ => PlaceHolder(r' ')})})
    }

    public func hasValidchar(r: Int64, c: Int64): Bool {
        buffer[r][c].char != r'\0'
    }

    public func setPostion(r: Int64, c: Int64): Unit {
        row = r
        col = c
    }

    public func getPosition(): (row: Int64, col: Int64) {
        (row, col)
    }

    public func get(r: Int64, c: Int64): PlaceHolder {
        buffer[r][c]
    }

    public func set(ph: PlaceHolder): Bool {
        let w = getDispWidth(ph.char)
        buffer[row][col] = ph
        col ++
        if (w > 1) {
            set(PlaceHolder(r'\0'))
        }
        if (col >= size.width) {
            row ++
            col = 0
        }
        true
    }

    public func resize(rows: Int64, cols: Int64): Unit {
        let nSize = TSize(cols, rows)
        let nBuffer = Array<Array<PlaceHolder>>(rows, {_ => Array<PlaceHolder>(cols, {_ => PlaceHolder(r' ')})})
        let width = min(size.width, nSize.width)
        let height = min(size.height, nSize.height)
        var i = 0
        while (i < height) {
            for (j in 0 .. width) {
                nBuffer[i][j] = buffer[i][j]
            }
            i++
        }
        size = nSize
        buffer = nBuffer
        let _ = width
    }

    public func clear(): Unit {
        buffer = Array<Array<PlaceHolder>>(size.height, {_ => Array<PlaceHolder>(size.width, {_ => PlaceHolder(r' ')})})
    }

    public func copy(c: Int64, r: Int64, width: Int64, height: Int64): ConsoleBuffer {
        let result = ConsoleBuffer(height, width)
        var i = 0
        while (i < height) {
            for (j in 0 .. width) {
                result.buffer[i][j] = buffer[r + i][c + j]
            }
            i++
        }
        result
    }

    public operator func ==(ot: ConsoleBuffer): Bool {
        if (size != ot.size) {
            return false
        }
        var result: Bool = true
        var r = 0
        while (result && (r < height)) {
            for (c in 0 .. width) {
                if (buffer[r][c] == ot.buffer[r][c]) {
                    result = false
                    break
                }
            }
            r++
        }
        result
    }

    public prop height: Int64 {
        get() { size.height }
    }

    public prop width: Int64 {
        get() { size.width }
    }
}

public open class TBufferedRender <: Render {
    public static var CONSOLE: Option<AnsiConsole> = None

    private var _size: TSize
    private var _autoWrap: Bool = false
    private var fixedTopRows: Int64 = 0
    private var fixedBottomRows: Int64 = 0

    private var buffer: ConsoleBuffer

    private var _foreground: ?AnsiColor = None
    private var _background: ?AnsiColor = None
    private let _styles = HashSet<AnsiTextStyle>()

    public init(cols: Int64, rows: Int64) {
        this._size = TSize(cols, rows)
        buffer = ConsoleBuffer(cols, rows)
    }

    public func getConsole(): Option<AnsiConsole> {
        CONSOLE
    }

    public func setFixedRows(top: Int64, bottom: Int64): Unit {
        fixedTopRows = top
        fixedBottomRows = bottom
    }

    public func setForeground(color: AnsiColor): Unit {     //设置前景色
        _foreground = color
    }

    public func setBackground(color: AnsiColor): Unit {     //设置背景色
        _background = color
    }

    public func setTextStyles(styles: Array<AnsiTextStyle>): Unit {     //设置文本样式
        _styles.add(all: styles)
    }


    public func setStyle(fg: AnsiColor, bg: AnsiColor, styles: Array<AnsiTextStyle>): Unit {
        _foreground = fg
        _background = bg
        _styles.add(all: styles)
    }

    public func setPostion(row: Int64, col: Int64): Unit {
        buffer.setPostion(row, col)
    }

    public func write(char: Rune): Unit {
        if (let Some(console) <- CONSOLE) {
            console.write(console.getEscapeSequence(_foreground, _background, _styles) + char.toString())
        }

        buffer.set(PlaceHolder(char, colors:(_foreground, _background), styles: _styles))
    }

    public func write(text: String): Unit {
        if (let Some(console) <- CONSOLE) {
            console.write(console.getEscapeSequence(_foreground, _background, _styles) + text)
        }

        let s = text.toRuneArray()
        for (i in 0 .. s.size) {
            buffer.set(PlaceHolder(s[i], colors:(_foreground, _background), styles: _styles))
        }
    }

    public func write(col: Int64, row: Int64, text: String): Unit {
        if (let Some(console) <- CONSOLE) {
            console.gotoxy(col + 1, row + 1)
        }
        buffer.setPostion(row, col)
        write(text)
    }

    public func write(rect: TRect, text: Array<String>): Unit {
        for (i in rect.top .. rect.height) {
            write(rect.left, i, text[i])
        }
    }

    public func flush(): Unit {
        if (let Some(console) <- CONSOLE) {
            var i = 0
            var str: String = ""
            while (i < size.height) {
                console.gotoxy(1, i + 1)
                str = ""
                for (j in 0 .. size.width) {
                    let ph = buffer.get(i, j)
                    if (ph.char == r'\0') { continue }
                    if ((j == size.width - 1) && (getDispWidth(ph.char) > 1)) {
                        str += " "
                    } else {
                        str += console.getEscapeSequence(ph.foreground, ph.background, ph.styles) + ph.char.toString()
                    }
                }
                console.write(str)
                i++
            }
            let _ = str
        }
    }

    public func resize(cols: Int64, rows: Int64): Unit {
        let nSize = TSize(cols, rows)
        if (size == nSize) { return }
        _size = nSize
        buffer.resize(_size.height, _size.width)
    }

    public func clear(): Unit {
        buffer.clear()
    }

    public func clear(rect!: TRect): Unit {
        var i = 0
        while(i < rect.height) {
            buffer.setPostion(i, rect.left)
            for (_ in 0 .. rect.width) {
                buffer.set(PlaceHolder(r' '))
            }
            i++
        }
    }

    public prop workRect: TRect {
        get() { TRect(TPoint(0, fixedTopRows), size.width, size.height - fixedBottomRows)}
    }

    public prop size: TSize {  //当前可渲染的行数和列数
        get() { _size }
    }

    public prop col: Int64 {   //当前光标所在的列号
        get() { buffer.getPosition()[1] }
    }

    public prop row: Int64 {   //当前光标所在的行号
        get() { buffer.getPosition()[0] }
    }

    public mut prop autoWrap: Bool {    //是否自动换行
        get() { _autoWrap }
        set(v) { _autoWrap = v }
    }
}