@echo off

set NUCLEUS_LIBS_DIR=C:\NET\Billiards\Libs
set PLATFORM=Windows
set CONFIG=Release

if CONFIG == "Release" set SUFFIX=_s else set SUFFIX=_d

set BUILD_DIR=Build
set SUBPATH=%PLATFORM%\Lib

setlocal enabledelayedexpansion

for %%A in (
    "%BUILD_DIR%\openal-soft\fmt-11.2.0\alsoft.fmt.dir\%CONFIG%\alsoft.fmt.lib"     "OpenAL"
    "%BUILD_DIR%\Assimp\lib\%CONFIG%\assimp-vc145-mt.lib"                           "Assimp"
    "%BUILD_DIR%\lib\%CONFIG%\alsoft.common.lib"                                    "OpenAL"
    "%BUILD_DIR%\lib\%CONFIG%\alsoft.excommon.lib"                                  "OpenAL"
    "%BUILD_DIR%\lib\%CONFIG%\OpenAL32.lib"                                         "OpenAL"
    "%BUILD_DIR%\lib\%CONFIG%\basisu_encoder.lib"                                   "basis_universal"
    "%BUILD_DIR%\lib\%CONFIG%\Bullet3Common.lib"                                    "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\BulletCollision.lib"                                  "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\BulletDynamics.lib"                                   "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\BulletInverseDynamics.lib"                            "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\BulletSoftBody.lib"                                   "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\LinearMath.lib"                                       "Bullet"
    "%BUILD_DIR%\lib\%CONFIG%\gmock.lib"                                            "googletest"
    "%BUILD_DIR%\lib\%CONFIG%\gmock_main.lib"                                       "googletest"
    "%BUILD_DIR%\lib\%CONFIG%\gtest.lib"                                            "googletest"
    "%BUILD_DIR%\lib\%CONFIG%\gtest_main.lib"                                       "googletest"
    "%BUILD_DIR%\lib\%CONFIG%\ImGui.lib"                                            "imgui"
    "%BUILD_DIR%\lib\%CONFIG%\libprotobuf.lib"                                      "Protobuf"
    "%BUILD_DIR%\lib\%CONFIG%\libprotobuf-lite.lib"                                 "Protobuf"
    "%BUILD_DIR%\lib\%CONFIG%\libprotoc.lib"                                        "Protobuf"
    "%BUILD_DIR%\lib\%CONFIG%\Lua.lib"                                              "lua"
    "%BUILD_DIR%\lib\%CONFIG%\ogg.lib"                                              "vorbis"
    "%BUILD_DIR%\lib\%CONFIG%\vorbis.lib"                                           "vorbis"
    "%BUILD_DIR%\lib\%CONFIG%\vorbisenc.lib"                                        "vorbis"
    "%BUILD_DIR%\lib\%CONFIG%\vorbisfile.lib"                                       "vorbis"
    "%BUILD_DIR%\lib\%CONFIG%\opus.lib"                                             "opus"
    "%BUILD_DIR%\lib\%CONFIG%\xatlas.lib"                                           "xatlas"
    "%BUILD_DIR%\lib\%CONFIG%\yaml-cpp.lib"                                         "yaml-cpp"
    "%BUILD_DIR%\lib\%CONFIG%\zip.lib"                                              "libzip"
    "%BUILD_DIR%\lib\%CONFIG%\zlibstatic.lib"                                       "Zlib"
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
                    copy "%%F" "!DEST_DIR!\%%~nF%SUFFIX%%%~xF" /Y
                )
            )
        ) else echo Error: Library "!SRC!" does not exist
        
        set "SRC="
    )    
)

endlocal
pause
