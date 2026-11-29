# AppKit‑Swift HelloWorld
极简 macOS AppKit GUI 示例，使用 Swift + CMake + Xcode 生成器构建。

> ⚠️ 注意：输出产物是原始可执行二进制，**不是完整 `.app` 应用包**，只能通过终端执行运行，Finder双击无法正常工作。

## 项目文件清单
```
├── CMakeLists.txt     # CMake构建配置
├── hello.swift        # Swift AppKit源码
└── README.md          # 本说明文档
```

## 环境要求
- macOS 系统
- Xcode（需要包含 Swift 编译器、AppKit框架、cmake）

## 编译 & 运行步骤

```bash
# 1. 清理旧构建产物（可选，保证干净构建）
git clean -dxff .

# 2. CMake生成Xcode工程，输出目录 build/
cmake -B build -G Xcode

# 3. 执行编译构建
cmake --build build

# 4. 终端运行程序，弹出GUI窗口
./build/Debug/hello
```

## 生成分发 DMG 镜像

```bash
git clean -dxff .

# 编译 Release .app
cmake -B build -G Xcode && cmake --build build --config Release

create-dmg \
    --volname "HelloAppKit Install" \
    --window-pos 200 120 \
    --window-size 600 300 \
    --app-drop-link 420 120 \
    "hello‑appkit.dmg" \
    "build/Release/hello.app"
```

## 关键问题说明：@main 入口的差异
> 问题：
> 手动命令行编译：`swiftc hello.swift -framework AppKit -o hello`，**不需要写 `@main`，可以直接写顶层执行代码**；
> CMake + Xcode生成器编译同一个源码，**必须写 `@main`，禁止直接写顶层执行代码**。

### 根本原因：两种不同的 Swift 编译模式
1. **脚本模式（手动 swiftc 默认模式，不加 `-parse‑as‑library`）**
```bash
swiftc hello.swift -framework AppKit -o hello
```
- 编译器默认把源码当做脚本文件；
- **允许文件顶层直接写执行语句**（`let app = NSApplication.shared`、`app.run()` 裸写在文件顶层）；
- 不允许使用 `@main` 注解，`@main` 和顶层执行代码二者互斥。

2. **库/模块模式（CMake‑Xcode 自动开启 `-parse‑as‑library`）**
CMake 使用 `-G Xcode` 生成 Xcode 工程，传给 `swiftc` 自动带上编译参数 **`‑parse‑as‑library`**
- 该模式把源码当作库/模块单元，**禁止文件顶层写可执行表达式语句**；
- 所有业务执行逻辑必须放在函数内部；
- 程序入口必须显式使用 `@main` 标注 struct/class，由它的 `static func main()` 作为程序入口。

> 报错对照：
> - 如果在 `-parse‑as‑library` 模式下裸写顶层代码：`error: expressions are not allowed at the top level`
> - 如果脚本模式同时写顶层代码 + `@main`：`error: 'main' attribute cannot be used in a module that contains top‑level code`

### 小结对照表
| 编译方式 | 隐含编译参数 | 是否允许顶层执行代码 | 入口方式 |
|---|---|---|---|
| `swiftc` 手动编译 | 默认，无 `-parse‑as‑library` | ✅允许 | 直接写顶层代码 |
| CMake + Xcode 生成器 | 自动传入 `-parse‑as‑library` | ❌禁止 | 必须使用 `@main` |

## 源码简要说明
- `hello.swift`：使用 AppKit 的 `NSWindow`、`NSApplication` 创建一个简单窗口；`@main struct AppMain` 为程序入口，内部调用 `app.run()` 启动GUI事件循环。
- `CMakeLists.txt`：使用 `find_library()` 查找系统 `AppKit.framework`，避免直接写 `-framework AppKit` 在Xcode生成器下出现链接解析bug。

## 常见坑点
1. ❌不要直接 `target_link_libraries(hello -framework AppKit)`，Xcode生成器会错误解析为 `-lAppKit`，报 `framework '-lAppKit' not found`，务必使用 `find_library()`。
2. ⚠️产物只是裸二进制，缺少 `Info.plist`，Finder双击无法运行，**必须终端执行**。
3. AppKit最佳实践：不要在 `NSWindow init()` 构造函数内调用 `makeKeyAndOrderFront`，窗口创建完成后在外部调用显示。

## 手动编译命令（仅作对比，本CMake项目不使用）
```bash
# 脚本模式，此版本源码不能带 @main，直接顶层写 app.run()
swiftc hello.swift -framework AppKit -o hello
./hello
