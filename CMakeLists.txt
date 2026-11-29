# 设置CMake最低支持版本，3.14是能够较好支持Swift语言的最低版本
cmake_minimum_required(VERSION 3.14)

# 定义项目：项目名 HelloWorldSwift，版本1.0.0，项目编程语言为 Swift
# CMake会根据LANGUAGES Swift启用swift编译器检测、编译规则
project(HelloWorldSwift VERSION 1.0.0 LANGUAGES Swift)

# -------------------------- macOS APP Bundle 配置 --------------------------
# Info.plist 配置键值，CMake自动填充进生成的Info.plist
set(MACOSX_BUNDLE_BUNDLE_NAME "HelloAppKit")
set(MACOSX_BUNDLE_EXECUTABLE_NAME "hello")
set(MACOSX_BUNDLE_GUI_IDENTIFIER "com.example.helloappkit")
set(MACOSX_BUNDLE_BUNDLE_VERSION "${PROJECT_VERSION}")
set(MACOSX_BUNDLE_SHORT_VERSION_STRING "${PROJECT_VERSION}")
# Resources目录内图标文件名，仅文件名，不能写路径
set(MACOSX_BUNDLE_ICON_FILE "HelloIcon.icns")

# 图标源文件：工程根目录 hello.png（Icon Composer导出）
set(ICON_SRC "${CMAKE_SOURCE_DIR}/hello.png")
set(ICONSET_DIR "${CMAKE_BINARY_DIR}/HelloIcon.iconset")
set(ICNS_OUT "${CMAKE_BINARY_DIR}/HelloIcon.icns")

# 编译阶段自动调用sips + iconutil，从hello.png生成icns
add_custom_command(
  OUTPUT ${ICNS_OUT}
  COMMAND ${CMAKE_COMMAND} -E make_directory ${ICONSET_DIR}
  COMMAND sips -z 16 16       ${ICON_SRC} --out ${ICONSET_DIR}/icon_16x16.png
  COMMAND sips -z 32 32       ${ICON_SRC} --out ${ICONSET_DIR}/icon_16x16@2x.png
  COMMAND sips -z 32 32       ${ICON_SRC} --out ${ICONSET_DIR}/icon_32x32.png
  COMMAND sips -z 64 64       ${ICON_SRC} --out ${ICONSET_DIR}/icon_32x32@2x.png
  COMMAND sips -z 128 128     ${ICON_SRC} --out ${ICONSET_DIR}/icon_128x128.png
  COMMAND sips -z 256 256     ${ICON_SRC} --out ${ICONSET_DIR}/icon_128x128@2x.png
  COMMAND sips -z 256 256     ${ICON_SRC} --out ${ICONSET_DIR}/icon_256x256.png
  COMMAND sips -z 512 512     ${ICON_SRC} --out ${ICONSET_DIR}/icon_256x256@2x.png
  COMMAND sips -z 512 512     ${ICON_SRC} --out ${ICONSET_DIR}/icon_512x512.png
  COMMAND sips -z 1024 1024   ${ICON_SRC} --out ${ICONSET_DIR}/icon_512x512@2x.png
  COMMAND iconutil -c icns ${ICONSET_DIR} -o ${ICNS_OUT}
  DEPENDS ${ICON_SRC}
  COMMENT "🔨 Generating HelloIcon.icns from hello.png (Icon Composer export)"
)
add_custom_target(generate_icns DEPENDS ${ICNS_OUT})

# 查找系统AppKit框架
# find_library：macOS平台专用命令，在系统SDK路径搜索AppKit系统框架
# 搜索结果存入变量 APPKIT_FRAMEWORK；找到后变量保存AppKit.framework的完整路径
find_library(APPKIT_FRAMEWORK AppKit REQUIRED)

# 创建可执行目标，把生成的icns加入源文件列表
add_executable(hello
    hello.swift
    ${ICNS_OUT}
)

# ✅ 顺序关键：先add_executable，再add_dependencies
add_dependencies(hello generate_icns)

# 开启macOS .app Bundle
set_target_properties(hello PROPERTIES
    MACOSX_BUNDLE TRUE
)

# 将生成的icns部署进 .app/Contents/Resources
set_source_files_properties(${ICNS_OUT}
    PROPERTIES
        MACOSX_PACKAGE_LOCATION "Resources"
)

target_link_libraries(hello PRIVATE ${APPKIT_FRAMEWORK})
