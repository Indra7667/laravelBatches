@echo off
echo ^> running command ^" php artisan make:migration create_%%name%%_table ^"
echo .
timeout /t 1 /nobreak > nul

echo ^> to ^set postgre^'s schema, use dot between schema name and table name
echo ^| example^: generic^.sectors
echo .
timeout /t 1 /nobreak > nul

echo ^> eloquent convention for data tables are plural snake_case
echo ^| example^: neo_users or roles
echo .
timeout /t 1 /nobreak > nul

echo ^> eloquent convention for pivot tables are singular_singular
echo ^| example ^: user_role or role_user
echo ^| if you use eloquent convention,
echo ^| add ^use Illuminate^\Database^\Eloquent^\Relations^\Pivot
echo ^| and ^extend the model to Pivot instead of Model
echo .
timeout /t 1 /nobreak > nul

echo ^> unless you have specific reason, avoid prefixes
echo ^| example ^: write users instead of tbl_users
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
goto :EMPTY
)

:EMPTY
echo ^> input cannot be empty
GOTO :GENERATEPROJECT

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
