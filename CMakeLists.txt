cmake_minimum_required(VERSION 3.14)
project(HelloWorldSwift VERSION 1.0.0 LANGUAGES Swift)

# 查找 AppKit 框架
find_library(APPKIT_FRAMEWORK AppKit)

add_executable(hello hello.swift)

# 传入找到的框架变量
target_link_libraries(hello ${APPKIT_FRAMEWORK})
