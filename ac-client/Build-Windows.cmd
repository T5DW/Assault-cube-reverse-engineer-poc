@echo off
setlocal
cd /d "%~dp0"
where zig >nul 2>nul
if errorlevel 1 goto mingw
zig c++ -target x86-windows-gnu -std=c++17 -O2 -Wall -Wextra -shared src/proxy/proxy.cpp src/client.cpp src/config/settings.cpp src/hooks/patches.cpp src/utils/utilhook.cpp Src/Game/game.cpp src/proxy/forwarders.S src/proxy/opengl32.def -luser32 -o OPENGL32.dll
exit /b %errorlevel%
:mingw
where i686-w64-mingw32-g++ >nul 2>nul
if errorlevel 1 goto missing
i686-w64-mingw32-g++ -std=c++17 -O2 -Wall -Wextra -shared -static-libgcc -static-libstdc++ src/proxy/proxy.cpp src/client.cpp src/config/settings.cpp src/hooks/patches.cpp src/utils/utilhook.cpp Src/Game/game.cpp src/proxy/forwarders.S src/proxy/opengl32.def -luser32 -o OPENGL32.dll
exit /b %errorlevel%
:missing
echo Install Zig or i686 MinGW-w64 g++ and add its bin folder to PATH.
exit /b 1
