@echo off
echo ^> running command php artisan make:component ^<path^> ^<--view^>
echo ^> use dot on ^query to ^set ^dir
echo ^> example: dir.dir.file-name
echo ^> note that file will be generated in resources/views/components/^<path^>
CALL:GENERATECOMPONENT
EXIT /B %ERRORLEVEL%

:RETRY
echo ^> ^path cannot be empty
goto :GENERATECOMPONENT

:GENERATECOMPONENT
set /p query="path: "
IF DEFINED query (
GOTO :ASKCLASS
) ELSE (
 goto :RETRY
)

:ASKCLASS
CHOICE /c yn /n /m "generate class? [Y]es / [N]o"
IF %ERRORLEVEL% EQU 1 GOTO :RUNQUERYCLASS
IF %ERRORLEVEL% EQU 2 GOTO :RUNQUERYVIEW

:MORE
CHOICE /c yn /n /m "make more? [Y]es / [N]o"
IF %ERRORLEVEL% EQU 1 GOTO :GENERATECOMPONENT
IF %ERRORLEVEL% EQU 2 GOTO :CLOSEWINDOW

:RUNQUERYCLASS
php artisan make:component %query%
goto :MORE


:RUNQUERYVIEW
php artisan make:component %query% --view
goto :MORE


:CLOSEWINDOW
echo .
echo .
echo ^> command ^executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
