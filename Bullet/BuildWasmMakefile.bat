set EMSDK_EMCC=%EMSDK%\upstream\emscripten
set EMCC_TOOLCHAIN_FILE="%EMSDK_EMCC%\cmake\Modules\Platform\Emscripten.cmake"
md BuildWasm
cd BuildWasm

cmake -DCMAKE_TOOLCHAIN_FILE=%EMCC_TOOLCHAIN_FILE% -G "Unix Makefiles" %* ..
