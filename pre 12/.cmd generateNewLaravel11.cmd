@echo off
echo ^> running command create-project laravel 11 ^<name^>
CALL:GENERATEPROJECT
GOTO :FINISH
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="name: "

IF DEFINED query (
composer create-project laravel/laravel:^11.* %query%
) ELSE (
goto :retry
)

:retry
echo name cannot be empty
goto :GENERATEPROJECT

:FINISH
echo .
echo .
echo ^> command executed
echo ^> press any key to exit
pause
EXIT /B 0