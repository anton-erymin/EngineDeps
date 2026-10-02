project(xatlas)

cmake_minimum_required(VERSION 3.24)

set(XATLAS_SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR}/source/xatlas)

file(GLOB_RECURSE XATLAS_SRC
	${XATLAS_SRC_DIR}/*.cpp
	${XATLAS_SRC_DIR}/*.h
)

add_library(xatlas STATIC ${XATLAS_SRC})

target_include_directories(xatlas PUBLIC ${XATLAS_SRC_DIR})

if (MSVC)
    set_target_properties(xatlas PROPERTIES FOLDER 3rdparty)
    
elseif(EMSCRIPTEN)

    target_compile_options(xatlas PRIVATE -Wno-misleading-indentation)
    target_compile_options(xatlas PRIVATE -Wno-deprecated-copy)
    
    target_precompile_headers(xatlas PRIVATE 
        ${XATLAS_SRC_DIR}/btBulletCollisionCommon.h
        ${XATLAS_SRC_DIR}/btBulletDynamicsCommon.h)
        
    target_compile_options(xatlas PRIVATE -pthread)
    target_link_options(xatlas PRIVATE -pthread)
endif()
