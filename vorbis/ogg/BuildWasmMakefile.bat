set EMSDK_EMCC=%EMSDK%\upstream\emscripten
set EMCC_TOOLCHAIN_FILE="%EMSDK_EMCC%\cmake\Modules\Platform\Emscripten.cmake"
md BuildWasm
cd BuildWasm

call "c:\Program Files\CMake\bin\cmake" -DCMAKE_BUILD_TYPE=%1 -DCMAKE_TOOLCHAIN_FILE=%EMCC_TOOLCHAIN_FILE% -G "Unix Makefiles" ..
