@echo off

REM Local .m2/settings.xml needs to have credencials of Anypoint Platform

echo Please wait...

echo "Deploying json-logger to Exchange..."

echo mvn clean deploy
mvn clean deploy

IF /I "%ERRORLEVEL%" NEQ "0" (
  echo "[ERROR] Failed deploying json-logger to Exchange"
 REM  exit 1
)