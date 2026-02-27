@echo off
echo ^> clear = removes cached config, better for development
echo ^> cache = cache the config, and by extend, env variables into config
echo ^> caching config completely unload env file from the framework without deleting the file

CHOICE /c ea /n /m "run as? cl[E]ar / c[A]che"
IF %ERRORLEVEL% EQU 1 set type="clear"
IF %ERRORLEVEL% EQU 2 set type="cache"
cls

echo ^> running ^[php artisan config:%type%^]
php artisan config:%type%

echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0