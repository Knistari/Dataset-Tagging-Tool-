@echo off
title Dataset Tagger (close this window to stop)
cd /d "%~dp0"
set PORT=8765

where python >nul 2>nul
if %errorlevel%==0 (
  start "" cmd /c "timeout /t 2 >nul & start http://localhost:%PORT%/Tagger.html"
  python -m http.server %PORT% --bind 127.0.0.1
  goto :eof
)

where py >nul 2>nul
if %errorlevel%==0 (
  start "" cmd /c "timeout /t 2 >nul & start http://localhost:%PORT%/Tagger.html"
  py -m http.server %PORT% --bind 127.0.0.1
  goto :eof
)

echo Python not found. Opening Tagger.html directly.
echo (ZIP export works; "Export to folder" may be unavailable.)
start "" "%~dp0Tagger.html"
pause
