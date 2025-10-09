@echo off
:START
echo ^> running command php artisan make:migration %%query%%_table
echo ^> The naming convention is ^<action^>_^<name^>_table ^:
echo ^> 1^) Write query in plural snake_case
echo ^> 2^) Write query in ^<action^>_^<name^> format
echo ^> example: create_users not user
echo ^> to set postgre^'s schema, use dot between schema name and table name
echo ^> example^: schemaAbcd^.sectors
echo .
echo .
GOTO :GENERATEPROJECT

:retry
echo ^> input cannot be empty
pause
cls
GOTO :START

:GENERATEPROJECT
set /p query="query: "
IF DEFINED query (
php artisan make:migration %query%_table
goto :END
) ELSE (
goto :retry
)

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to exit
pause
EXIT /B 0