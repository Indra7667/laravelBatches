@echo off
echo ^> running command php artisan make:provider ^<name^>
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:retry
echo name cannot be empty
goto :GENERATEPROJECT

:GENERATEPROJECT
set /p query="name: "
IF DEFINED query (
php artisan make:provider %query%
goto :END
) ELSE (
goto :retry
)

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
