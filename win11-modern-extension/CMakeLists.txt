cmake_minimum_required(VERSION 3.20)
project(PasteEmptyFolderExt LANGUAGES CXX RC)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Link MSVC runtime statically so no VC++ Redistributable is required on target PCs
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")

add_definitions(-DUNICODE -D_UNICODE -DWIN32_LEAN_AND_MEAN)

add_library(PasteEmptyFolderExt SHARED
    src/ExplorerCommand.cpp
    src/PasteEmptyFolder.def
    src/PasteEmptyFolderExt.rc
)

target_link_libraries(PasteEmptyFolderExt PRIVATE
    ole32
    oleaut32
    shell32
    shlwapi
    uuid
    runtimeobject
)

add_executable(PasteEmptyFolderHost WIN32
    src/HostStub.cpp
    src/PasteEmptyFolder.rc
    src/Host.manifest
)

target_link_libraries(PasteEmptyFolderHost PRIVATE
    user32
    gdi32
    gdiplus
    dwmapi
    advapi32
    ole32
    oleaut32
    shell32
    shlwapi
    uuid
)
