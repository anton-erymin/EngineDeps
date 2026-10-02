set NDK_TOOLCHAIN_FILE="%NDK%\build\cmake\android.toolchain.cmake"
mkdir BuildAndroid
cd BuildAndroid
call cmake -DCMAKE_TOOLCHAIN_FILE=%NDK_TOOLCHAIN_FILE% -DGLEW_EGL=ON -G "Unix Makefiles" ..
