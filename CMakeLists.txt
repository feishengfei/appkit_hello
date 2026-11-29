# 设置CMake最低支持版本，3.14是能够较好支持Swift语言的最低版本
cmake_minimum_required(VERSION 3.14)

# 定义项目：项目名 HelloWorldSwift，版本1.0.0，项目编程语言为 Swift
# CMake会根据LANGUAGES Swift启用swift编译器检测、编译规则
project(HelloWorldSwift VERSION 1.0.0 LANGUAGES Swift)

# find_library：macOS平台专用命令，在系统SDK路径搜索AppKit系统框架
# 搜索结果存入变量 APPKIT_FRAMEWORK；找到后变量保存AppKit.framework的完整路径
find_library(APPKIT_FRAMEWORK AppKit)

# add_executable：声明生成可执行程序
# 第一个参数 hello：可执行目标名称，最终产出二进制文件名 hello
# 第二个参数 hello.swift：参与编译的源代码文件
add_executable(hello hello.swift)

# target_link_libraries：为hello目标设置链接依赖
# 将查找到的AppKit框架链接进可执行程序，Swift代码中import AppKit才可以正常使用API
target_link_libraries(hello ${APPKIT_FRAMEWORK})

