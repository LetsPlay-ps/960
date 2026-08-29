@echo off
setlocal EnableDelayedExpansion
title Let's Play - Upload to GitHub
cd /d "%~dp0"
cls

echo ===================================================================
echo               LET'S PLAY - GITHUB UPLOAD WIZARD
echo ===================================================================
echo.

:: =====================================================================
:: [1] GITHUB REPOSITORY URL CONFIGURATION / إعداد رابط مستودع جيت هب
:: Put your GitHub repository URL here (e.g. https://github.com/username/lets-play.git)
:: أو يمكنك تركها فارغة وسيطلب منك إدخالها عند تشغيل السكريبت
:: =====================================================================
set "REPO_URL=https://github.com/LetsPlay-ps/960.git"

:: =====================================================================
:: If REPO_URL is not set above, ask the user interactively
:: =====================================================================
if "%REPO_URL%"=="" (
    echo [?] Enter your GitHub repository URL:
    echo     (Example: https://github.com/YOUR_USERNAME/lets-play.git)
    echo.
    set /p "REPO_URL=>> GitHub URL: "
)

if "%REPO_URL%"=="" (
    echo.
    echo [X] Error: No repository URL provided!
    echo     Please provide a valid GitHub repository URL.
    echo.
    pause
    exit /b 1
)

echo.
echo [*] Target Repository: %REPO_URL%
echo.

:: =====================================================================
:: [2] FIND GIT EXECUTABLE
:: =====================================================================
set "GIT_CMD=git"
where git >nul 2>nul
if %errorlevel% neq 0 (
    if exist "C:\Program Files\Git\cmd\git.exe" (
        set "GIT_CMD=C:\Program Files\Git\cmd\git.exe"
    ) else if exist "C:\Program Files (x86)\Git\cmd\git.exe" (
        set "GIT_CMD=C:\Program Files (x86)\Git\cmd\git.exe"
    ) else if exist "%LOCALAPPDATA%\Programs\Git\cmd\git.exe" (
        set "GIT_CMD=%LOCALAPPDATA%\Programs\Git\cmd\git.exe"
    ) else (
        echo [X] Git is not installed or not found in PATH!
        echo.
        echo     Please download and install Git for Windows:
        echo     https://git-scm.com/download/win
        echo.
        pause
        exit /b 1
    )
)

echo [✔] Git found successfully.
echo.

:: =====================================================================
:: [3] GIT INITIALIZATION & STAGING
:: =====================================================================
echo [*] Initializing Git repository...
if not exist ".git" (
    "%GIT_CMD%" init
)

:: Ensure user identity is configured in Git
"%GIT_CMD%" config user.email >nul 2>nul
if %errorlevel% neq 0 (
    "%GIT_CMD%" config user.email "ahmed.elattar@example.com"
    "%GIT_CMD%" config user.name "Ahmed Elattar"
)

echo [*] Staging all files...
"%GIT_CMD%" add .

echo [*] Committing changes...
"%GIT_CMD%" commit -m "Upload Let's Play Host by Ahmed Elattar - PS4 7.00-9.60 Exploit"

echo [*] Setting default branch to main...
"%GIT_CMD%" branch -M main

echo [*] Configuring remote origin...
"%GIT_CMD%" remote remove origin >nul 2>nul
"%GIT_CMD%" remote add origin "%REPO_URL%"

echo.
echo ===================================================================
echo [*] Pushing files to GitHub (Branch: main)...
echo ===================================================================
echo.

"%GIT_CMD%" push -u origin main

if %errorlevel% neq 0 (
    echo.
    echo [!] Standard push failed. Trying with force push (--force)...
    "%GIT_CMD%" push -u origin main --force
)

if %errorlevel% equ 0 (
    echo.
    echo ===================================================================
    echo  [✔] SUCCESS! Project uploaded to GitHub successfully!
    echo  [✔] تم رفع المشروع بنجاح إلى حسابك على جيت هب!
    echo ===================================================================
    echo.
) else (
    echo.
    echo ===================================================================
    echo  [X] Push encountered an issue.
    echo      Please verify your GitHub credentials / Personal Access Token.
    echo ===================================================================
    echo.
)

pause
