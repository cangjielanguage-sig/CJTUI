package acnl.terminal.core

public class TApplication<T> where T <: Render {
    private let mainWindow: TWindow
    private let size: TSize = TSize(0, 0)

    public init(render: T) {
        //这里需要探测控制台的尺寸
        let (w, h) = (640, 480)
        mainWindow = TWindow(0, 0, width: w, height: h)
        mainWindow.onGetRender = { => render }
    }

    public func run(): Unit {

    }
}