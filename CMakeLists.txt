cmake_minimum_required(VERSION 3.5)
project(Nucleus3rdpartyLibraries)

set(CMAKE_CXX_STANDARD 20)

macro(DisableExceptions)
    set(compiler_flags CMAKE_CXX_FLAGS CMAKE_CXX_FLAGS_DEBUG CMAKE_CXX_FLAGS_RELEASE CMAKE_CXX_FLAGS_RELWITHDEBINFO CMAKE_CXX_FLAGS_MINSIZEREL)

    foreach(flag_var ${compiler_flags})
        # Remove exceptions
        string(REPLACE "/D_HAS_EXCEPTIONS=0" "" ${flag_var} "${${flag_var}}")
        string(REPLACE "/EHsc" "" ${flag_var} "${${flag_var}}")
        string(REPLACE "/EHs-c-" "" ${flag_var} "${${flag_var}}")
        set(${flag_var} "${${flag_var}} /EHs-c- /D_HAS_EXCEPTIONS=0")
    endforeach()
endmacro()

macro(EnableExceptions)
    set(compiler_flags CMAKE_CXX_FLAGS CMAKE_CXX_FLAGS_DEBUG CMAKE_CXX_FLAGS_RELEASE CMAKE_CXX_FLAGS_RELWITHDEBINFO CMAKE_CXX_FLAGS_MINSIZEREL)

    foreach(flag_var ${compiler_flags})
        # Remove exceptions
        string(REPLACE "/EHsc" "" ${flag_var} "${${flag_var}}")
        string(REPLACE "/EHs-c-" "" ${flag_var} "${${flag_var}}")
        string(REPLACE "/D_HAS_EXCEPTIONS=0" "" ${flag_var} "${${flag_var}}")
        set(${flag_var} "${${flag_var}} /EHsc")
    endforeach()
endmacro()

if (WIN32)    
    add_compile_options(/GR-)
    add_compile_options($<$<CONFIG:Release>:/GL>)       
    add_compile_options($<$<CONFIG:Debug>:/MDd>)
    add_compile_options($<$<CONFIG:Release>:/MT>)
endif()

DisableExceptions()

#add_subdirectory(Bullet)
#add_subdirectory(imgui)
#add_subdirectory(opus)
#add_subdirectory(lua)
#add_subdirectory(protobuf/cmake)
#add_subdirectory(vorbis)
#add_subdirectory(xatlas)
#add_subdirectory(yaml-cpp)
#add_subdirectory(openvr)
#add_subdirectory(basis_universal)
#add_subdirectory(SPIRV-Cross)
#add_subdirectory(shaderc)
#add_subdirectory(zlib)
#add_subdirectory(libzip)

EnableExceptions()
# Build only with exceptions
add_subdirectory(openal-soft)
#add_subdirectory(googletest)

# Assimp requires both exceptions and RTTI /GR
#add_compile_options(/GR)
#add_subdirectory(Assimp)
