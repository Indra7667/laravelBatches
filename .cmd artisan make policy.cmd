@echo off
echo ^> running command php artisan make:policy ^<name^>Policy
echo ^> The naming convention is ^:
echo ^> 1^) Write name in PascalCase ^/ CapitalCase
echo ^> 2^) Write name in singular case ^(no plural words^)
echo ^> 3^) Don't add file extension ^( in this case^, php^)
echo ^> 4^) use slash to note a folder ^( example Development^/App^)
echo ^> 5^) by default, the save location is in app^/Policies^/^.^.^.
CALL:GENERATEPROJECT
EXIT /B %ERRORLEVEL%

:retry
echo name cannot be empty
goto :GENERATEPROJECT

:GENERATEPROJECT
set /p query="name: "
IF DEFINED query (
php artisan make:policy %query%Policy
goto :END
) ELSE (
goto :retry
)

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
