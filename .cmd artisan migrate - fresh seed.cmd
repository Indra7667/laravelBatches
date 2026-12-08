@echo off
echo ^> running command php artisan migrate^:fresh --seed
echo .
echo .
timeout /t 1 /nobreak > nul
GOTO :CONTROL

:GENERATEPROJECT
(php artisan migrate:fresh --seed)

:END
(echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0)

:CONTROL
CALL:GENERATEPROJECT
CALL:END
