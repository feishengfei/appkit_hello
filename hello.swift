import AppKit

class HelloWorldWindow: NSWindow {
    override init(contentRect: NSRect, styleMask style: NSWindow.StyleMask, backing backingStoreType: NSWindow.BackingStoreType, defer flag: Bool) {
        super.init(contentRect: contentRect, styleMask: style, backing: backingStoreType, defer: flag)
        self.title = "Hello, World!"
        self.makeKeyAndOrderFront(nil)
    }
}

// ✅ @main 作为程序入口，不再写顶层裸代码
@main
struct AppMain {
    static func main() {
        let app = NSApplication.shared
        _ = HelloWorldWindow(
            contentRect: NSRect(x: 0, y: 0, width: 400, height: 300),
            styleMask: [.titled, .closable],
            backing: .buffered,
            defer: false
        )
        app.run()
    }
}
