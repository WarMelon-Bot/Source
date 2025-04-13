@echo off
set oldSystemPath=%PATH%
set compilerPath=%~dp0Tools/w64devkit/bin
set PATH=%compilerPath%;%PATH%
%compilerPath%/make debuginstall COMPILE_PLATFORM=mingw64 BUILD_GAME_SO=1 BUILD_GAME_QVM=1
pause
set PATH=%oldSystemPath%