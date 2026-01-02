package acnl.examples.simple

import std.time

import acnl.terminal.core.{TWidget, Render}
import acnl.terminal.widgets.{TLabel, TListBox}
import acnl.terminal.core.{AnsiColor, AnsiConsole}
import acnl.terminal.consoles.TAnsiConsole
import acnl.terminal.core.TBorderStyle
import acnl.terminal.core.{TSize, TAlign, TVerticalAlign}
import acnl.terminal.renders.TBufferedRender
import acnl.unicode.*

main(): Int64 {
    let console = TAnsiConsole()
    let render = TBufferedRender(TSize(200, 30))
    TBufferedRender.CONSOLE = console
    TWidget.RENDER = render

    let widget = TListBox(3, 3, width: 20, height:4)   //TWidget(cw: 20, ch: 1) 
    //widget.onUpdated = { => widget.render(console)}
    widget.beginChange()

    widget.text = "this is a test.\naaaaaaa\n     bbbbbb\nc     c"
    widget.width = 12
    widget.border.style = TBorderStyle.ROUNDED
    widget.height = 9

    //widget.align = RIGHT
    //widget.valign = MIDDLE
    widget.background = AnsiColor.BLUE
    widget.border.background = AnsiColor.CYAN
    widget.setShadowColor(AnsiColor.RED)
    widget.endChange()

    let label1 = TLabel(2, 0, "this is a text这是一个测试this is a text", width: 80)
    label1.background = AnsiColor.RED

    let label = TLabel(70, 9, "", width: 80)
    label.onUpdated = { => 
        label.render()
    }
    label.beginChange()
    label.height = 20
    label.border.style = TBorderStyle.SINGLE
    label.addChild(widget)
    label.addChild(label1)
    label.endChange()

    let start = time.MonoTime.now()
    render.flush()
    println(time.MonoTime.now() - start)

    console.reset()

    let x = "adsfasfasfasdfas延河asd我爱北京天安门asdfasdfasdfasdfas测试"
    x.toRuneArray().iterator().forEach({ ch => print(getDispWidth(ch))})
    println()
    println(getDispWidth(x))
    println(getDispWidth(getLeftByWidth(x, 40)))
    println(getRightByWidth(x, 32))
    println(getCenterByWidth(x, 20))
    println(getLeftByWidth(x, 17))
    println(getCenterByWidth(x, 25))
    println(getRightByWidth(x, 17))

    println("this is a text这是一个测试this is a text".size)
    println("this is a text这是一个测试this is a text".width())
    return 0
}