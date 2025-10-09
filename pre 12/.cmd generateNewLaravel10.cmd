@echo off
echo ^> running command create-project laravel 10 ^<name^>
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="name: "
IF DEFINED query (
composer create-project laravel/laravel:^10.* %query%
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
echo ^> press any key to exit
pause
EXIT /B 0