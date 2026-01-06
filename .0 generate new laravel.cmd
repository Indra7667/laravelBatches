@echo off
:START
echo ^> running command ^" laravel new %%name%% ^"
GOTO :CREATE

:EMPTY
echo ^> input cannot be empty
GOTO :CREATE

:CREATE
set /p name="name : "
IF [%name%] == [] GOTO :EMPTY
laravel new %name%
echo ^> command executed, press any key to ^exit
pause >nul
exit /B
