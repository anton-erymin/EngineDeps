project(ImGui)

cmake_minimum_required(VERSION 3.24)
set(CMAKE_CXX_STANDARD 17)
 
file(GLOB IMGUI_SRC
	"Include/*.h"
	"Include/*.cpp")

list(APPEND IMGUI_SRC 
        Include/backends/imgui_impl_opengl3.cpp
        Include/backends/imgui_impl_opengl3.h)
        
if (WIN32)
    list(APPEND IMGUI_SRC 
        Include/backends/imgui_impl_win32.cpp
        Include/backends/imgui_impl_win32.h)
elseif (ANDROID)
    list(APPEND IMGUI_SRC 
        Include/backends/imgui_impl_android.cpp
        Include/backends/imgui_impl_android.h)
endif()

add_compile_definitions(IMGUI_BUILD)

add_library(ImGui STATIC ${IMGUI_SRC})

target_include_directories(ImGui PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/Include)

if (MSVC)
    target_include_directories(ImGui PUBLIC Include/${CMAKE_CURRENT_SOURCE_DIR}/backends)
    target_compile_definitions(ImGui PRIVATE IMGUI_IMPL_OPENGL_LOADER_GLEW)
    set_target_properties(ImGui PROPERTIES FOLDER 3rdparty)
endif()
