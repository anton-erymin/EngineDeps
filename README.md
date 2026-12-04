# EngineDeps

This is a project for building all required 3rdparty libraries for Nucleus.

Configure CMake:

Set manually CMAKE_POLICY_VERSION_MINIMUM=3.5

Disable all *TEST*, *EXAMPLE*, *DEMO*, *SHARED*, *EXTRA*, *INSTALL*, *ENABLE* variables
It can takes several iterations to disable all variables and run CMake without errors.
Some ENABLE vars
Enable ZLIB_INSTALL
In VS switch OpenAL to static library and disable exceptions

OpenAL and googltest builds only with exceptions enabled
