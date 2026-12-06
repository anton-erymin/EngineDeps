@echo off

set NUCLEUS_LIBS_DIR=C:\NET\EngineDeps-v1
set PLATFORM=Windows
set CONFIG=Release
set BUILD_DIR=Build
set SUBPATH=%PLATFORM%\Lib
set DEBUG_MODE=0

rem set "DEBUG_SUFFIX="
rem set "D_SUFFIX="

if %CONFIG% == "Release" (
    set SUFFIX=_s    
    ) else (
    set SUFFIX=_d
    set DEBUG_SUFFIX=_Debug
    set D_SUFFIX=d
    )

rem set "DEBUG_SUFFIX="
rem set "D_SUFFIX="

setlocal enabledelayedexpansion

if %DEBUG_MODE% neq 0 echo Working in debug mode (no actulaly copies)

echo %DEBUG_SUFFIX%

for %%A in (    
    "%BUILD_DIR%\Assimp\lib\%CONFIG%\assimp-vc145-mt%DEBUG_SUFFIX%.lib"                           "Assimp"    
    "%BUILD_DIR%\lib\%CONFIG%\OpenAL32%DEBUG_SUFFIX%.lib"                                         "OpenAL"
    "%BUILD_DIR%\lib\%CONFIG%\OpenAL32%DEBUG_SUFFIX%.dll"                                         "OpenAL"
    "%BUILD_DIR%\lib\%CONFIG%\basisu_encoder%DEBUG_SUFFIX%.lib"                                   "basis_universal"
    "%BUILD_DIR%\lib\%CONFIG%\Bullet3Common%DEBUG_SUFFIX%.lib"                                    "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\BulletCollision%DEBUG_SUFFIX%.lib"                                  "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\BulletDynamics%DEBUG_SUFFIX%.lib"                                   "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\BulletInverseDynamics%DEBUG_SUFFIX%.lib"                            "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\BulletSoftBody%DEBUG_SUFFIX%.lib"                                   "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\LinearMath%DEBUG_SUFFIX%.lib"                                       "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\gmock%DEBUG_SUFFIX%.lib"                                            "googletest"    
    "%BUILD_DIR%\lib\%CONFIG%\gtest%DEBUG_SUFFIX%.lib"                                            "googletest"
    "%BUILD_DIR%\lib\%CONFIG%\gtest_main%DEBUG_SUFFIX%.lib"                                       "googletest"
    "%BUILD_DIR%\lib\%CONFIG%\ImGui%DEBUG_SUFFIX%.lib"                                            "imgui"
    "%BUILD_DIR%\lib\%CONFIG%\libprotobuf%D_SUFFIX%.lib"                                          "Protobuf"
    "%BUILD_DIR%\lib\%CONFIG%\libprotobuf-lite%D_SUFFIX%.lib"                                     "Protobuf"    
    "%BUILD_DIR%\lib\%CONFIG%\Lua%DEBUG_SUFFIX%.lib"                                              "lua"
    "%BUILD_DIR%\lib\%CONFIG%\ogg%DEBUG_SUFFIX%.lib"                                              "vorbis"
    "%BUILD_DIR%\lib\%CONFIG%\vorbis%DEBUG_SUFFIX%.lib"                                           "vorbis"
    "%BUILD_DIR%\lib\%CONFIG%\vorbisenc%DEBUG_SUFFIX%.lib"                                        "vorbis"
    "%BUILD_DIR%\lib\%CONFIG%\vorbisfile%DEBUG_SUFFIX%.lib"                                       "vorbis"
    "%BUILD_DIR%\lib\%CONFIG%\opus%DEBUG_SUFFIX%.lib"                                             "opus"
    "%BUILD_DIR%\lib\%CONFIG%\xatlas%DEBUG_SUFFIX%.lib"                                           "xatlas"
    "%BUILD_DIR%\lib\%CONFIG%\yaml-cpp%DEBUG_SUFFIX%.lib"                                         "yaml-cpp"
    "%BUILD_DIR%\lib\%CONFIG%\zip%DEBUG_SUFFIX%.lib"                                              "libzip"
    "%BUILD_DIR%\lib\%CONFIG%\zlibstatic%D_SUFFIX%.lib"                                           "Zlib"
    "%BUILD_DIR%\lib\%CONFIG%\spirv-cross-core%D_SUFFIX%.lib"                                     "SPIRV-Cross"
    "%BUILD_DIR%\lib\%CONFIG%\spirv-cross-glsl%D_SUFFIX%.lib"                                     "SPIRV-Cross"
    "%BUILD_DIR%\lib\%CONFIG%\shaderc_combined%DEBUG_SUFFIX%.lib"                                 "shaderc"
    "%BUILD_DIR%\lz4\%CONFIG%\lz4.lib"                                                            "lz4"
) do (
    if not defined SRC (
        set "SRC=%%~A"        
    ) else (        
        set DEST_DIR=%NUCLEUS_LIBS_DIR%\%%~A\%SUBPATH%
        
        if exist !SRC! (            
            if not exist "!DEST_DIR!\" (                
                echo Error: Destination dir engine library !DEST_DIR! does not exist! ) else (
                
                for %%F in (!SRC!) do (                    
                    echo Copying: !SRC! into !DEST_DIR!\%%~nF%SUFFIX%%%~xF
                    if %DEBUG_MODE% equ 0 copy "%%F" "!DEST_DIR!\%%~nF%SUFFIX%%%~xF" /Y
                )
            )
        ) else echo Error: Library "!SRC!" does not exist
        
        set "SRC="
    )    
)

endlocal
pause
