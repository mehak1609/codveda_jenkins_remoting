@echo off
REM Jenkins Remote Node Auto-Connect Script

REM Set variables
set JENKINS_URL=http://10.81.210.76:8080/
set NODE_NAME=remote-node
set WORK_DIR=C:\jenkins-agent
set SECRET=ebc68c0366c0199a0208c0194518952c30826915a56a9c587f08ae0bad730584

REM Download agent.jar if not already present
if not exist "%WORK_DIR%\agent.jar" (
    echo Downloading agent.jar...
    curl.exe -sO %JENKINS_URL%jnlpJars/agent.jar -o "%WORK_DIR%\agent.jar"
)

REM Start Jenkins agent
echo Starting Jenkins agent...
java -jar "%WORK_DIR%\agent.jar" -url %JENKINS_URL% -secret %SECRET% -name "%NODE_NAME%" -webSocket -workDir "%WORK_DIR%"

pause



