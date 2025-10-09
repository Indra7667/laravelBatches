@echo off
:START
echo ^> running command ^" php artisan make:migration create_%%name%%_table ^"
echo ^> 1^) Write name in plural snake_case
echo ^> 2^) name is table name
echo ^> example: users not user
echo ^> to set postgre^'s schema, use dot between schema name and table name
echo ^> example^: schemaAbcd^.sectors
GOTO :CREATE

:EMPTY
echo ^> input cannot be empty
pause
cls
GOTO :START

:CREATE
set /p name="name : "
IF [%name%] == [] GOTO :EMPTY
php artisan make:migration create_%name%_table
echo ^> command executed, press any key to exit
pause >nul
exit /B
