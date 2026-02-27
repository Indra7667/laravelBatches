@echo off
:START
echo ^> running command ^" php artisan make:migration create_%%name%%_table ^"
echo .
echo ^> to ^set postgre^'s schema, use dot between schema name and table name
echo ^> example^: schemaA^.sectors
echo .
echo ^> eloquent convention for data tables are plural snake_case
echo ^> example^: neo_users or roles
echo .
echo ^> eloquent convention for pivot tables are singular_singular
echo ^> example ^: user_role or role_user
echo ^> personally, I found singular_plural to be easier
echo ^> if you use eloquent convention, 
echo ^> add ^use Illuminate^\Database^\Eloquent^\Relations^\Pivot
echo ^> and ^extend the model to Pivot instead of Model
echo .
echo ^> unless you have specific reason, avoid prefixes
echo ^> example ^: write users instead of tbl_users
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
