project(Lua)

cmake_minimum_required(VERSION 3.24)

set(SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR}/src)

file(GLOB_RECURSE SRC
	${SRC_DIR}/*.c
	${SRC_DIR}/*.h
)

add_library(Lua STATIC ${SRC})
