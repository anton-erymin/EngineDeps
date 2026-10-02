project(ImGui)

cmake_minimum_required(VERSION 3.24)
set(CMAKE_CXX_STANDARD 17)
 
file(GLOB IMGUI_SRC "*.h" "*.cpp")

list(APPEND IMGUI_SRC 
        backends/imgui_impl_opengl3.cpp
        backends/imgui_impl_opengl3.h
        backends/imgui_impl_vulkan.cpp
        backends/imgui_impl_vulkan.h)
        
if (WIN32)
    list(APPEND IMGUI_SRC 
        backends/imgui_impl_win32.cpp
        backends/imgui_impl_win32.h)
elseif (ANDROID)
    list(APPEND IMGUI_SRC 
        backends/imgui_impl_android.cpp
        backends/imgui_impl_android.h)
endif()

add_compile_definitions(IMGUI_BUILD)

add_library(ImGui STATIC ${IMGUI_SRC})

target_include_directories(ImGui PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

find_package(Vulkan REQUIRED)
target_link_libraries(ImGui PRIVATE Vulkan::Vulkan)

if (MSVC)
    target_include_directories(ImGui PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/backends)
    target_compile_definitions(ImGui PRIVATE IMGUI_IMPL_OPENGL_LOADER_GLEW)
    set_target_properties(ImGui PROPERTIES FOLDER 3rdparty)
endif()
