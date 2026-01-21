@echo off
echo ^> running command php artisan db^:seed^<flags^>
echo ^> class are optional to run individual class
echo .
echo .
CALL:GETFLAG
EXIT /B %ERRORLEVEL%

:GETFLAG
set /p query="class: "
IF DEFINED query (
echo ^> running command php artisan migrate:%query%
php artisan db:seed --class=%query%
goto :END
) ELSE (
echo ^> running command php artisan db:seed
php artisan db:seed
goto :END
)

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
