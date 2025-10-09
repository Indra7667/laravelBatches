@echo off
echo ^> running command php artisan migrate^<flags^>
echo ^> flags are optional. common flags ^:
echo ^> ^:status
echo ^> ^:fresh
echo ^> ^:fresh --seed
echo ^> ^:refresh
echo ^> ^:refresh --seed
echo ^> ^:reset
echo ^> ^:rollback
echo ^> ^:rollback ^-^-pretend
echo ^> ^:rollback ^-^-step^=^<digit^>
echo ^> ^:rollback ^-^-batch^=^<digit^>
echo .
echo .
CALL:GETFLAG
EXIT /B %ERRORLEVEL%

:GETFLAG
set /p query="flags: "
IF DEFINED query (
echo ^> running command php artisan migrate%query%
php artisan migrate%query%
goto :END
) ELSE (
echo ^> running command php artisan migrate
php artisan migrate
goto :END
)

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
