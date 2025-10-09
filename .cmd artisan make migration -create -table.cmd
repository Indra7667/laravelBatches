@echo off
:START
echo ^> running command ^" php artisan make:migration create_%%name%%_table ^"
echo ^> name should be plural
echo ^> to ^set postgre^'s schema, use dot between schema name and table name
echo ^> example^: schemaA^.sectors
GOTO :CREATE

:CREATE
set /p name="name : "
IF [%name%] == [] GOTO :EMPTY
php artisan make:migration create_%name%_table
echo ^> command executed, press any key to exit
pause >nul
exit /B

:EMPTY
echo ^> input cannot be empty
GOTO :CREATE
