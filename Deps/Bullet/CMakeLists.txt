project(Bullet)

cmake_minimum_required(VERSION 3.24)

set(BULLET_SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR}/Include)

file(GLOB_RECURSE BULLET_SRC
	${BULLET_SRC_DIR}/*.cpp
	${BULLET_SRC_DIR}/*.h
)

add_library(Bullet STATIC ${BULLET_SRC})

target_include_directories(Bullet PUBLIC ${BULLET_SRC_DIR})

if (MSVC)
    set_target_properties(Bullet PROPERTIES FOLDER 3rdparty)
    
elseif(EMSCRIPTEN)

    target_compile_options(Bullet PRIVATE -Wno-misleading-indentation)
    target_compile_options(Bullet PRIVATE -Wno-deprecated-copy)
    
    target_precompile_headers(Bullet PRIVATE 
        ${BULLET_SRC_DIR}/btBulletCollisionCommon.h
        ${BULLET_SRC_DIR}/btBulletDynamicsCommon.h)
        
    target_compile_options(Bullet PRIVATE -pthread)
    target_link_options(Bullet PRIVATE -pthread)
endif()
