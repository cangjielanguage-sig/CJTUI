package acnl.examples.simple

import std.time

import acnl.terminal.core.{TWidget, Render, TComponent, TWindow}
import acnl.terminal.widgets.{TLabel, TListBox}
import acnl.terminal.core.{AnsiColor, AnsiConsole}
import acnl.terminal.consoles.TAnsiConsole
import acnl.terminal.core.TBorderStyle
import acnl.terminal.core.{TSize, TAlign, TVerticalAlign}
import acnl.terminal.renders.TBufferedRender

func test_widget(): Unit {
    let console = TAnsiConsole()
    let render = TBufferedRender(200, 32)
    TBufferedRender.CONSOLE = console
    let widget = TListBox(3, 3, width: 20, height:4)   //TWidget(cw: 20, ch: 1) 
    //widget.onUpdated = { => widget.render(console)}
    widget.beginChange()
    widget.caption = "我爱北京天安门"
    widget.text = "this is a test.\n延河\nad\n我爱北京天安门\nas     b\nbbbbb\nc     ctext This is a text 这是一个测试 This is a text This"
    widget.width = 40
    widget.border.style = TBorderStyle.ROUNDED
    widget.height = 9

    //widget.align = RIGHT
    //widget.valign = MIDDLE
    widget.background = AnsiColor.BLUE
    widget.border.background = AnsiColor.CYAN
    widget.setShadowColor(AnsiColor.RED)
    widget.setScrollable(true)
    widget.endChange()

    //这是一个测试
    let label1 = TLabel(2, 0, "this is a text This is a text 这是一个测试 This is a text This is a text Th这s is a text This is a text This is a text", width: 80)
    label1.background = AnsiColor.RED
    //label1.border.style = TBorderStyle.SINGLE
    label1.setScrollable(true)

    let label = TComponent(70, 9, width: 80, height: 20)
    label.onGetRender = { => render }
    label.onUpdated = { => 
        label.render()
    }
    label.beginChange()
    label.height = 20
    label.border.style = TBorderStyle.SINGLE
    label.add(widget)
    label.add(label1)
    label.endChange()

    widget.scrollDown(2)
    widget.scrollRight(1)
/*
    let start = time.MonoTime.now()
    render.flush()
    println(time.MonoTime.now() - start)
*/

}

main(): Int64 {
///*
    let console = TAnsiConsole()
    let render = TBufferedRender(200, 32)
    TBufferedRender.CONSOLE = console

    let widget = TListBox(3, 3, width: 20, height:4)   //TWidget(cw: 20, ch: 1) 
    //widget.onUpdated = { => widget.render(console)}
    widget.beginChange()
    widget.caption = "我爱北京天安门"
    widget.text = "this is a test.\n延河\nad\n我爱北京天安门\nas     b\nbbbbb\nc     ctext This is a text 这是一个测试 This is a text This"
    widget.width = 40
    widget.border.style = TBorderStyle.ROUNDED
    widget.height = 9

    //widget.align = RIGHT
    //widget.valign = MIDDLE
    widget.background = AnsiColor.BLUE
    widget.border.background = AnsiColor.CYAN
    widget.setShadowColor(AnsiColor.RED)
    widget.setScrollable(true)
    widget.endChange()

    let w = TWindow(0, 0, width: 100, height: 20)
    w.beginChange()
    w.onGetRender = { => render}
    w.onUpdated = { => w.render() }
    w.border.foreground = AnsiColor.WHITE
    w.border.style = TBorderStyle.THICK
    w.caption = "窗口标题"
    w.setShadowColor(AnsiColor.MAGENTA)
    w.endChange()

    w.add(widget)
    w.updated()
//*/
//    test_widget()
    console.reset()

    return 0
}