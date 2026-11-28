@echo off
rem Community tuning profile for VIctoryUnified v2.0.
rem Place beside the upstream START.bat. Keep upstream license and notices.
rem Requires a built runtime and user-supplied authorized game files.
rem No game assets, binaries or personal paths are included.
rem Usage: RTX-Optimized.cmd [game-folder] or RTX-Optimized.cmd warm
setlocal EnableExtensions DisableDelayedExpansion
if not exist "%~dp0START.bat" (
    echo ERROR: Place this script beside VIctoryUnified START.bat.
    exit /b 2
)
set "VICTORY_CONSOLE=series-s"
set "VICTORY_TEXTURE_NO_WAIT=0"
set "VICTORY_LEVELS_ON_DEMAND=0"
set "VICTORY_WAVE64_PAIRED=1"
set "VICTORY_F16_NEAREST=1"
set "VICTORY_TEXBACK_ASYNC=0"
rem Conservative defaults; users may override these two experimental settings.
if not defined VICTORY_CARD_BUFFERS_MB set "VICTORY_CARD_BUFFERS_MB=1024"
if not defined VICTORY_UPLOAD_AHEAD set "VICTORY_UPLOAD_AHEAD=1"
set "VICTORY_WINDOWS_BAR_MB=1024"
set "VICTORY_THIN_THREADS=4"
set "VICTORY_RENDER_SCALE=0.5"
set "VICTORY_AMBIENT=0.5"
set "VICTORY_AMBIENT_AIR=1.0"
set "VICTORY_FRAME_INTERVAL_MS=33.333"
set "VICTORY_E5_TARGETS=r11g11b10"
rem Keep the upstream persistent shader cache and save directories.
rem Frame generation is external (optional Lossless Scaling); not enabled here.
echo VIctoryUnified RTX tuning profile
echo GPU buffer: %VICTORY_CARD_BUFFERS_MB% MB ^| Upload ahead: %VICTORY_UPLOAD_AHEAD%
pushd "%~dp0" || exit /b 2
call "%~dp0START.bat" %*
set "result=%errorlevel%"
popd
if not "%result%"=="0" echo Launcher exited with code %result%.
exit /b %result%
