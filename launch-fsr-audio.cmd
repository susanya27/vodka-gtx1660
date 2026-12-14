@echo off
setlocal
set "BIN=%~dp0target\release"
if "%~1"=="" goto usage
set "LARP_UPSCALER=fsr"
set "LARP_FRAME_GENERATION=2x"
set "LARP_FRAME_GENERATOR=fsr"
set "LARP_FSR_CURRENT_ONLY=0"
set "LARP_MULTI="
set "LARP_MFG_CONTROL="
set "LARP_AUDIO_ASYNC=1"
set "LARP_AUDIO_PRIORITY=1"
set "LARP_AUDIO_BUFFER_MS=200"
set "LARP_XMA_HOLD_MS=150"
set "LARP_VSYNC=1"
set "LARP_DEFER_LISTS=0"
set "LARP_RESOLUTION=1920x1080"
set "LARP_SHADER_REPLACE=%BIN%\shader-replace"
set "LARP_FSR_PATH=%BIN%\fsr"
"%BIN%\vodka.exe" run "%~f1" --execute --console series-s
exit /b %ERRORLEVEL%
:usage
echo Usage: launch-fsr-audio.cmd "path-to-game.exe"
exit /b 1
