@echo off
REM Jenkins Remote Node Auto-Connect Script for remote-node2
set JENKINS_URL=http://10.81.210.76:8080/
set NODE_NAME=remote-node2
set WORK_DIR=C:\jenkins-agent3
set SECRET=d9c25e9c67416871d894bca33cff22dd77065ef9691322e0938929366305990f

if not exist "%WORK_DIR%" mkdir "%WORK_DIR%"
if not exist "%WORK_DIR%\agent.jar" (
    echo Downloading agent.jar...
    curl.exe -sO %JENKINS_URL%jnlpJars/agent.jar -o "%WORK_DIR%\agent.jar"
)

echo Starting Jenkins agent...
java -jar "%WORK_DIR%\agent.jar" -url %JENKINS_URL% -secret %SECRET% -name "%NODE_NAME%" -webSocket -workDir "%WORK_DIR%"
pause
