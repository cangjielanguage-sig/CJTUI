package acnl.terminal.core

public interface Focusable <: EventProcessor {
    func getTableIndex(): Int64
    func setFocused(value: Bool): Unit
    func setEnabled(value: Bool): Unit
    mut prop onEnter: ()->Unit
    mut prop onExit: ()->Unit
    mut prop onEnabled: ()->Unit
    mut prop onDisabled: ()->Unit
}