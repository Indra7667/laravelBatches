@echo off
echo ^> running command php artisan migrate^:fresh --seed
echo .
echo .
CALL:DO
EXIT /B %ERRORLEVEL%

:DO
php artisan migrate:fresh --seed
goto :END

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
