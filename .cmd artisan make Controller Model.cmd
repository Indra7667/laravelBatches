@echo off
echo ^> this command is not recommended
echo ^> use Resource Controller instead
echo .
echo .
echo ^> running command php artisan make:controller ModelController/^<name^>Controller ^-^-resource
echo ^> The naming convention is ^:
echo ^> 1^) Write name in PascalCase ^/ CapitalCase
echo ^> 2^) Write name in singular case ^(no plural words^)
echo ^> 3^) Don't add file extension ^( in this case^, php^)
echo ^> 4^) Use slash to note a folder ^( example Admin^/AdminController ^)
echo .
echo .
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="name: "
IF DEFINED query (
php artisan make:controller ModelController/%query%Controller --resource
goto :END
) ELSE (
goto :retry
)

:retry
echo name cannot be empty
goto :GENERATEPROJECT

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
