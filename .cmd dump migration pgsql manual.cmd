@echo off
echo ^> running pg_dump
echo ^> The naming convention is ^:
echo ^> 1^) Write name in lower kebab-case
echo ^> 2^) Write name in singular case ^(no plural words^)
echo ^> 3^) Don't add file extension ^( in this case^, sql^)
echo ^> 2^) ends with -schema
CALL:DO
EXIT /B %ERRORLEVEL%

:DO
set /p query="name: "
IF DEFINED query (
pg_dump --no-owner --no-acl --host="localhost" --port="5432" --username="postgres" --dbname="personal" --schema-only > database\schema\pgsql-%query%-schema.sql
goto :END
) ELSE (
goto :retry
)

:retry
echo name cannot be empty
goto :DO

:END
echo .
echo .
echo ^> command executed
echo ^> press any key to ^exit
pause > nul
EXIT /B 0
