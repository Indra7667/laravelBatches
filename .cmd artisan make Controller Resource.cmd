@echo off
echo ^> running command php artisan make:controller Resources/^<name^>Controller ^-^-resource
echo ^> The naming convention is ^:
echo ^| 1^) Write name in PascalCase ^/ CapitalCase
echo ^| 2^) Write name in singular case ^(no plural words^)
echo ^| 3^) Don't add file extension ^( in this case^, php^)
echo ^| 4^) Use slash to note a folder ^( example Admin^/AdminController ^)
echo ^> do note that the generated controller would be stored inside
echo ^| the App/Http/Controllers/Resources directory
echo .
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:GENERATEPROJECT
set /p query="name: "
IF DEFINED query (
php artisan make:controller ResourceController/%query%Controller --resource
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
