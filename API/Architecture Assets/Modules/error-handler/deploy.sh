#!/bin/bash

# Local .m2/settings.xml needs to have credencials of Anypoint Platform

echo Please wait...

PROJECT_NAME=$(mvn help:evaluate -Dexpression=project.artifactId -q -DforceStdout)
PROJECT_VERSION=$(mvn help:evaluate -Dexpression=project.version -q -DforceStdout)

echo ""
echo ""
echo "####################################################################"
echo "####################################################################"
echo "######                                                        ######"
echo "###### Deploying $PROJECT_NAME (v$PROJECT_VERSION) to Exchange... ######"
echo "######                                                        ######"
echo "####################################################################"
echo "####################################################################"

echo ""
echo ""

echo mvn clean deploy
echo ""
echo ""
echo ""
mvn clean deploy

if [ $? != 0 ]
then
  echo "[ERROR] Failed deploying $PROJECT_NAME (v$PROJECT_VERSION) to Exchange"
  exit 1
fi
