@echo off
echo ^> running command php artisan make:policy ^<name^>Policy --model=^<model^>
echo ^> The naming convention is ^:
echo ^> 1^) Write name in PascalCase ^/ CapitalCase
echo ^> 2^) Write name in singular case ^(no plural words^)
echo ^> 3^) Don't add file extension ^( in this case^, php^)
echo ^> 4^) use slash to note a folder ^( example Development^/App^)
echo ^> 5^) by default, the save location is in app^/Policies^/^.^.^.
echo ^> 6^) use existing model name in app^/Models ^(this include directories^)
echo ^> note^: models are SingularPascalCase inside a PluralPascalCases directories
CALL:GETNAME
EXIT /B %ERRORLEVEL%

:RETRYNAME
echo name cannot be empty
goto :GETNAME

:RETRYMODEL
echo model cannot be empty
goto :GETMODEL

:GETNAME
set /p filename="name: "

IF DEFINED filename (
    goto :GETMODEL
) ELSE (
    goto :RETRYNAME
)

:GETMODEL
set /p modelname="model: "
IF DEFINED modelname (
    php artisan make:policy %filename%Policy --model=%modelname%
    goto :END
) ELSE (
    goto :RETRYMODEL
)

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
