@echo off
echo ^> running command create-project laravel 11 ^<query^>
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="name: "
IF DEFINED query (
composer create-project laravel/laravel:^11.* %query%
goto :AQUIREBREEZE
) ELSE (
goto :retry
)

:retry
echo query cannot be empty
goto :GENERATEPROJECT

:AQUIREBREEZE
cd %query%
echo ^> running command require laravel^/breeze ^-^-dev
composer require laravel/breeze --dev
php artisan breeze:install
goto :TERMINATE

:TERMINATE
echo .
echo .
echo ^> command executed, please continue by installing breeze
echo ^> press any key to exit
pause
EXIT /B 0