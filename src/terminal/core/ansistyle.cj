package acnl.terminal.core

import std.collection.HashSet

public struct AnsiStyle {
    public var foreground: ?AnsiColor = None
    public var background: ?AnsiColor = None
    public let styles: HashSet<AnsiTextStyle> = HashSet<AnsiTextStyle>()

    public init() {

    }

    public init(fg: AnsiColor, bg: AnsiColor, styles!: HashSet<AnsiTextStyle> = HashSet<AnsiTextStyle>()) {
        foreground = fg
        background = bg
        this.styles.add(all: styles)
    }

    public func isNone(): Bool {
        foreground.isNone() && background.isNone() && styles.isEmpty()
    }
}
