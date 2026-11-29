import AppKit

class HelloWorldWindow: NSWindow {
    override init(contentRect: NSRect, styleMask style: NSWindow.StyleMask, backing backingStoreType:BackingStoreType, defer flag: Bool) {
        super.init(contentRect: contentRect, styleMask: style, backing: backingStoreType, defer: flag)
        
        // 设置窗口标题
        self.title = "Hello, World!"
        
        // 显示窗口
        self.makeKeyAndOrderFront(nil)
    }
}

let app = NSApplication.shared

// 创建并显示窗口
let window = HelloWorldWindow(contentRect: NSRect(x: 0, y: 0, width: 400, height: 300), styleMask: [.titled, .closable], backing: .buffered, defer: false)

// 运行应用程序
app.run()
