@echo off
echo ^> running command php artisan make:class Services/^<name^>
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="name: "
IF DEFINED query (
php artisan make:class Services/%query%
goto :END
) ELSE (
goto :retry
)

:retry
echo name cannot be empty
goto :GENERATEPROJECT

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
