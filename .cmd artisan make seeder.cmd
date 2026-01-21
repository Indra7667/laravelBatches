@echo off
echo ^> running command php artisan make:seeder ^<query^>Seeder
echo ^> 1^) Write name in singular PascalCase
echo ^> example: User not users
echo .
echo .
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="query: "
IF DEFINED query (
php artisan make:seeder %query%Seeder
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
