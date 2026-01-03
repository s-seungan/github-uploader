@echo off
cd /d "%~dp0"
echo ======================================
echo Github Auto Upload
echo ======================================
echo.
echo Current folder: %CD%
echo.

echo [1/5] Git init...
git init
if errorlevel 1 (
    echo ERROR: Git init failed
    pause
    exit /b 1
)
echo OK: Git init complete
echo.

echo [2/5] Git add...
git add .
if errorlevel 1 (
    echo ERROR: Git add failed
    pause
    exit /b 1
)
echo OK: Git add complete
echo.

echo [3/5] Git commit...
git commit -m "ì²?ì»¤ë°‹: ?„ë¡œ?íŠ¸ ì´ˆê¸° ?Œì¼ ?…ë¡œ??
if errorlevel 1 (
    echo WARNING: No changes to commit
)
echo OK: Git commit complete
echo.

echo [4/5] Git remote add...
git remote remove origin 2>nul
git remote add origin https://github.com/s-seungan/github-uploader.git
echo OK: Git remote complete
echo.

echo [5/5] Git push...
git push -u origin main
if errorlevel 1 (
    echo ERROR: Git push failed
    echo.
    echo Possible reasons:
    echo - Need GitHub login
    echo - Repository does not exist
    echo - Check internet connection
    pause
    exit /b 1
)

echo.
echo ======================================
echo SUCCESS: Upload complete!
echo ======================================
echo.
pause
