@echo off
echo ^> running command php artisan schema^:dump ^<argument^>
echo ^> arguments are optional. common argument ^:
echo ^> ^--database=dbname
echo ^> ^--prune
echo ^> get dbname from laravel config^/database
echo ^> use prune to dump the current database schema and prune all existing migrations
echo .
echo .
CALL:GETARGS
EXIT /B %ERRORLEVEL%

:GETARGS
set /p query="flags: "
IF DEFINED query (
echo ^> php artisan schema:dump %query%
php artisan schema:dump %query%
goto :END
) ELSE (
echo ^> running command php artisan schema:dump
php artisan schema:dump
goto :END
)

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
