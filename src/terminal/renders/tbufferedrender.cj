package acnl.terminal.renders

import std.collection.HashSet

import acnl.terminal.core.Render
import acnl.terminal.core.{AnsiColor, AnsiTextStyle, AnsiConsole}
import acnl.terminal.core.{TPoint, TRect, TSize}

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
    private var position: (col: Int64, row: Int64) = (0, 0)

    public init() {
        //do nothing
    }

    public init(rows: Int64, cols: Int64) {
        size = TSize(cols, rows)
        buffer = Array<Array<PlaceHolder>>(rows, {_ => Array<PlaceHolder>(cols, {_ => PlaceHolder(r' ')})})
    }

    public func get(row: Int64, col: Int64): PlaceHolder {
        buffer[row][col]
    }

    public func set(row: Int64, col: Int64, ph: PlaceHolder): Unit {
        buffer[row][col] = ph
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
        var i = 0
        while (i < height) {
            for (j in 0 .. width) {
                buffer[i][j] = PlaceHolder(r' ')
            }
            i++
        }
    }

    public func copy(from: (col: Int64, row: Int64), width: Int64, height: Int64): ConsoleBuffer {
        let result = ConsoleBuffer(height, width)
        result.position = from
        let (col, row) = (from[0], from[1])
        var i = 0
        while (i < height) {
            for (j in 0 .. width) {
                result.buffer[i][j] = buffer[row + i][col + j]
            }
            i++
        }
        let _ = (col, row)
        result
    }

    public operator func ==(ot: ConsoleBuffer): Bool {
        if (size != ot.size) {
            return false
        }
        var result: Bool = true
        var row = 0
        while (result && (row < height)) {
            for (col in 0 .. width) {
                if (buffer[row][col] == ot.buffer[row][col]) {
                    result = false
                    break
                }
            }
            row++
        }
        result
    }

    public prop height: Int64 {
        get() { size.height }
    }

    public prop width: Int64 {
        get() { size.width }
    }

    public prop savedPostion: (col: Int64, row: Int64) {
        get() { position }
    }
}

public open class TBufferedRender <: Render {
    public static var CONSOLE: Option<AnsiConsole> = None

    private var _size: TSize
    private var _autoWrap: Bool = false
    private var pos: (Int64, Int64) = (0, 0)
    private var fixedTopRows: Int64 = 0
    private var fixedBottomRows: Int64 = 0

    private var buffer: ConsoleBuffer

    private var _foreground: ?AnsiColor = None
    private var _background: ?AnsiColor = None
    private let _styles = HashSet<AnsiTextStyle>()

    public init(size: TSize) {
        this._size = size
        buffer = ConsoleBuffer(size.height, size.width)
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

    public func setPostion(col: Int64, row: Int64): Unit {
        pos = (col, row)
    }

    public func write(char: Rune): Unit {
        let (col, row) = (pos[0], pos[1])        
 
        if (let Some(console) <- CONSOLE) {
            if (let Some(color) <- _background) {
                console.setBackground(color)
            }
            if (let Some(color) <- _foreground) {
                console.setForeground(color)
            }
            console.setFontStyles(_styles)
            console.gotoxy(col, row)
            console.write(char)
        }

        buffer.set(row, col, PlaceHolder(char, colors:(_foreground, _background), styles: _styles))

        if ((col + 1) >= size.width) {
            pos = (0, row + 1)
        } else {
            pos = (col + 1, row)
        }
    }

    public func write(text: String): Unit {
        if (let Some(console) <- CONSOLE) {
            if (let Some(color) <- _background) {
                console.setBackground(color)
            }
            if (let Some(color) <- _foreground) {
                console.setForeground(color)
            }
            console.setFontStyles(_styles)
            console.writeAt(pos[0], pos[1], text)
        }

        let s = text.toRuneArray()
        var (row, col) = (pos[1], pos[0])
        for (i in 0 .. s.size) {
            buffer.set(row, col + i, PlaceHolder(s[i], colors:(_foreground, _background), styles: _styles))
        }
        col += s.size
        if (col > buffer.width) {
            col = 0
            row++
        }
        pos = (col, row)
    }

    public func write(col: Int64, row: Int64, text: String): Unit {
        pos = (col, row)
        write(text)
    }

    public func write(rect: TRect, text: Array<String>): Unit {
        for (i in rect.top .. rect.height) {
            write(rect.left, i, text[i])
        }
    }

    private func putRune<T>(ph: PlaceHolder, console: T): Unit where T <: AnsiConsole {
        if (let Some(color) <- ph.background) {
            console.setBackground(color)
        }
        if (let Some(color) <- ph.foreground) {
            console.setForeground(color)
        }
        console.setFontStyles(ph.styles)
        console.write(ph.char)
    }

    public func flush(): Unit {
        if (let Some(console) <- CONSOLE) {
            var i = 0
            while (i < size.height) {
                console.gotoxy(0, i)
                for (j in 0 .. size.width) {
                    putRune(buffer.get(i, j), console)
                }
                i++
            }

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
            for (j in 0 .. rect.width) {
                buffer.set(rect.top + i, rect.left + j, PlaceHolder(r' '))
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
        get() { pos[0] }
    }

    public prop row: Int64 {   //当前光标所在的行号
        get() { pos[1] }
    }

    public mut prop autoWrap: Bool {    //是否自动换行
        get() { _autoWrap }
        set(v) { _autoWrap = v }
    }
}