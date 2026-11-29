// 导入macOS原生GUI框架 AppKit，提供NSWindow、NSApplication等全部桌面窗口API
import AppKit

/// 自定义窗口类，继承系统NSWindow
class HelloWorldWindow: NSWindow {
    /// 重写NSWindow的初始化构造函数
    /// - Parameters:
    ///   - contentRect: 窗口尺寸与位置 (x,y,宽,高)
    ///   - styleMask: 窗口样式掩码：标题栏、关闭按钮、缩放、最小化等开关
    ///   - backingStoreType: 绘图缓冲模式，.buffered代表双缓冲绘图
    ///   - flag: defer 是否延迟创建窗口，false代表初始化时立刻创建窗口对象
    override init(contentRect: NSRect,
                  styleMask style: NSWindow.StyleMask,
                  backing backingStoreType: NSWindow.BackingStoreType,
                  defer flag: Bool) {

        // 调用父类 NSWindow 的构造，必须先super.init完成对象初始化
        super.init(contentRect: contentRect,
                   styleMask: style,
                   backing: backingStoreType,
                   defer: flag)

        // 设置窗口顶部标题文字
        self.title = "Hello, World!"

        // ⚠️ 不在init里面调用makeKeyAndOrderFront
        // AppKit规范：构造阶段不要显示窗口；对象构造完毕外部再调用显示
    }
}

/// @main：Swift5.3+程序入口标记
/// 在 `-parse‑as‑library` 编译模式下禁止顶层执行代码，必须使用 @main 指定入口点
@main
struct AppMain {
    /// static func main() 程序真正入口函数，等价C语言main()
    static func main() {
        // 获取macOS AppKit全局唯一应用实例，所有GUI程序必须持有这个实例
        let app = NSApplication.shared

        // 创建自定义窗口实例，分配位置大小、窗口样式
        let window = HelloWorldWindow(
            contentRect: NSRect(x: 100, y: 100, width: 400, height: 300),
            styleMask: [.titled, .closable], // 开启：标题栏、关闭按钮
            backing: .buffered,
            defer: false
        )

        // 把窗口显示到屏幕、设置为键盘焦点窗口；放在构造外部，符合AppKit最佳实践
        window.makeKeyAndOrderFront(nil)

        // 启动AppKit事件循环！GUI程序核心，开始接收鼠标、键盘窗口消息，阻塞运行
        // app.run() 会一直运行直到窗口全部关闭，应用退出
        app.run()
    }
}
