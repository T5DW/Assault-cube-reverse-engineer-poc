@echo off
setlocal
cd /d "%~dp0"
zig c++ -target x86-windows-gnu -std=c++17 -O2 src/config/settings.cpp tests/settings_tests.cpp -o tests/settings-tests.exe
if errorlevel 1 exit /b 1
zig c++ -target x86-windows-gnu -std=c++17 -O2 src/utils/utilhook.cpp tests/utilhook_tests.cpp -o tests/utilhook-tests.exe
if errorlevel 1 exit /b 1
zig c++ -target x86-windows-gnu -std=c++17 -O2 src/utils/utilhook.cpp tests/write_tests_windows.cpp -o tests/write-tests.exe
if errorlevel 1 exit /b 1
tests\settings-tests.exe
if errorlevel 1 exit /b 1
tests\utilhook-tests.exe
if errorlevel 1 exit /b 1
tests\write-tests.exe
exit /b %errorlevel%
