@echo off
echo ^> running command php artisan make:component ^<path^> ^<--view^>
echo ^> use dot on query to set dir
echo ^> example: dir.dir.file-name
echo ^> note that file will be generated in resources/views/components/^<path^>
CALL:GENERATECOMPONENT
EXIT /B %ERRORLEVEL%

:GENERATECOMPONENT
set /p query="path: "
IF DEFINED query (
 SET /P class = "generate class? (Y/[N])"
 IF /I "%class%" == "Y" (CALL :RUNQUERYCLASS)
 IF /I "%class%" == "y" (CALL :RUNQUERYCLASS)
 IF /I "%class%" NEQ "Y" IF /I "%class%" NEQ "y" (CALL :RUNQUERYVIEW)
) ELSE (
 goto :RETRY
) 
echo ^> command done
goto :MORE

:RUNQUERYCLASS
php artisan make:component %query%

:RUNQUERYVIEW
php artisan make:component %query% --view

:MORE
SET /P REPEAT="Make more? (Y/[N])"
IF /I "%REPEAT%" == "Y" (GOTO :GENERATECOMPONENT)
IF /I "%REPEAT%" == "y" (GOTO :GENERATECOMPONENT)
IF /I "%REPEAT%" NEQ "Y" IF /I "%REPEAT%" NEQ "y" (GOTO :CLOSEWINDOW)

:RETRY
echo ^> path cannot be empty
goto :GENERATECOMPONENT

:CLOSEWINDOW
echo .
echo .
echo ^> command executed
pause
EXIT /B 0