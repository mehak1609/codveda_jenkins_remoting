@echo off
REM Jenkins Remote Node Auto-Connect Script for linux-node
set JENKINS_URL=http://10.81.210.76:8080/
set NODE_NAME=linux-node
set WORK_DIR=C:\jenkins-agent2
set SECRET=771bcec015b15f2a5432c847bc81977aeb23f74539141af193791203e98e1f54

if not exist "%WORK_DIR%" mkdir "%WORK_DIR%"
if not exist "%WORK_DIR%\agent.jar" (
    echo Downloading agent.jar...
    curl.exe -sO %JENKINS_URL%jnlpJars/agent.jar -o "%WORK_DIR%\agent.jar"
)

echo Starting Jenkins agent...
java -jar "%WORK_DIR%\agent.jar" -url %JENKINS_URL% -secret %SECRET% -name "%NODE_NAME%" -webSocket -workDir "%WORK_DIR%"
pause
