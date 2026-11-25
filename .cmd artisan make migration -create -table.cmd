@echo off
echo ^> running command php artisan make:migration create_^<query^>_table
echo .
timeout /t 1 /nobreak > nul

echo ^> The naming convention for the query is ^<action^>_^<tablename^>_table ^:
echo ^| example^: update_neo_users_table
echo .
timeout /t 1 /nobreak > nul

echo ^> to ^set postgre^'s schema, use dot after schema name followed by table name
echo ^| example^: city^.sectors
echo .
timeout /t 1 /nobreak > nul

echo ^> eloquent convention for data tables are plural snake_case
echo ^| example^: neo_users or roles
echo .
timeout /t 1 /nobreak > nul

echo ^> eloquent convention for m^:m pivot tables are singular_singular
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
GOTO :CONTROL

:CONTROL
CALL:GENERATEPROJECT
CALL:END

:GENERATEPROJECT
set /p query="query: "
IF DEFINED query (
echo ^> running php artisan make:migration create_%query%_table
php artisan make:migration create_%query%_table
goto :REPEAT
) ELSE (
goto :EMPTY
)

:EMPTY
echo ^> input cannot be empty
GOTO :GENERATEPROJECT

:REPEAT
CHOICE /c yn /n /m "make another? [Y]es / [N]o"
IF %ERRORLEVEL% EQU 1 (
    set query=
    GOTO :CONTROL
    )
IF %ERRORLEVEL% EQU 2 GOTO :END

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
