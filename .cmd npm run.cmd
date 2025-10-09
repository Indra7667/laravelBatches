@echo off
echo ^> dev = development app
echo ^> build = ready to use app

CHOICE /c db /n /m "run as? [D]ev / [B]uild"
IF %ERRORLEVEL% EQU 1 set type="dev"
IF %ERRORLEVEL% EQU 2 set type="build"
cls

echo ^> running as %type%
npm run %type%
