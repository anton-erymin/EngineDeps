This is a project for building all required 3rdparty libraries for Nucleus.

Configure CMake:

Set manually CMAKE_POLICY_VERSION_MINIMUM=3.5

Disable all *TEST*, *EXAMPLE*, *DEMO*, *SHARED*, *EXTRA*, *INSTALL*, *ENABLE* variables
It can takes several iterations to disable all variables and run CMake without errors.
Some ENABLE vars
Enable ZLIB_INSTALL
In VS switch OpenAL to static library and disable exceptions

OpenAL and googltest builds only with exceptions enabled

1. Separate build googltest and OpenAL with exceptions enabled
2. Build rest except Assimp and libzip
3. Run Install
4. Set CMAKE_PREFIX_PATH to install dir c:\Program Files\Nucleus3rdpartyLibraries\
5. Rename zs.lib to zlibstatic.lib in install dir
6. Enable libzip directory and build
