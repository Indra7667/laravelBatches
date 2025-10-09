@echo off
echo ^> running command create-project laravel 10 ^<query^>
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="name: "
IF DEFINED query (
composer create-project laravel/laravel:^10.* %query%
goto :AQUIREBREEZE
) ELSE (
goto :retry
)

:AQUIREBREEZE
cd %query%
echo ^> running command require laravel^/breeze ^-^-dev
composer require laravel/breeze --dev
goto :TERMINATE

:retry
echo query cannot be empty
goto :GENERATEPROJECT

:TERMINATE
echo .
echo .
echo ^> command executed
echo ^> press any key to exit
pause
EXIT /B 0