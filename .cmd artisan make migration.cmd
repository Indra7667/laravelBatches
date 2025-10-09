@echo off
echo ^> running command php artisan make:migration ^<query^>_table
echo ^> The naming convention is ^<action^>_^<name^>_table ^:
echo ^> 1^) Write name in plural snake_case
echo ^> 2^) Write name in ^<action^>_^<name^> ^format
echo ^> example: create_users not user
echo .
echo .
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="query: "
IF DEFINED query (
php artisan make:migration %query%_table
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
