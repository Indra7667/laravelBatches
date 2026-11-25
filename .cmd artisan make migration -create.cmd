@echo off
echo ^> running command php artisan make:migration create_^<query^>_table
echo .
timeout /t 1 /nobreak > nul

echo ^> The naming convention is ^<action^>_^<name^>_table ^:
echo ^| 1^) Write name in plural snake_case
echo ^| 2^) ^query is table name
echo ^| example: users not user
echo .
timeout /t 1 /nobreak > nul

echo ^> to ^set postgre^'s schema, use dot between schema name and table name
echo ^| example^: generic^.sectors
echo .
timeout /t 1 /nobreak > nul

CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="query: "
IF DEFINED query (
echo ^> running php artisan make:migration create_%query%_table
php artisan make:migration create_%query%_table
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
