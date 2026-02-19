echo 'Deploying new API for phase 2'

##########################################################
### Lines only needed if script is run inline in Azure ###
#mulesoftuse="$(mulesoftuse)"
#mulesoftpassword="$(mulesoftpassword)"
#organizationId="$(organizationId)"
#pomEnvName="$(pom.envName)"
#pomApplicationName="$(pom.applicationName)"
#anypointPlatformHost="$(anypoint.platform.host)"
#runtime="$(runtime)"
#workers="$(workers)"
#workerSize="$(worker_size)"
#anypointPlatformBaseUri="$(anypoint.platform.platform_base_uri)"
#anypointPlatformClientId="$(anypoint.platform.client_id)"
#anypointPlatformClientSecret="$(anypoint.platform.client_secret)"
#anypointEnv="$(anypoint.env)"
#autodiscovery="$(autodiscovery)"
#encryptKeySecureFiles="$(encrypt-key-secure-files-uat)"
#pomBuildingZip="$(pom.buildingZip)"
#pomJarFile="$(pom.jarFile)"
#pomPackaging="$(pom.packaging)"
##########################################################

#############################################################
### Lines used to read parameters when script is executed ###
###  from file (Prefered option as it's more flexible)    ###
### Reading arguments from Pipeline                       ###
mulesoftuse="$1"
mulesoftpassword="$2"
organizationId="$3"
pomEnvName="$4"
pomApplicationName="$5"
anypointPlatformHost="$6"
runtime="$7"
workers="$8"
workerSize="$9"
anypointPlatformBaseUri=${10}
anypointPlatformClientId=${11}
anypointPlatformClientSecret=${12}
anypointEnv=${13}
autodiscovery=${14}
encryptKeySecureFiles=${15}
pomBuildingZip=${16}
pomJarFile=${17}
pomPackaging=${18}
maxtimeoutmin=5
##########################################################

echo "################################"
echo "### Listing variables values ###"
echo "### ------------------------ ###"
echo "###                          ###"
echo "### organizationId=${organizationId}"
echo "### pomEnvName=${pomEnvName}"
echo "### pomApplicationName=${pomApplicationName}"
echo "### anypointPlatformHost=${anypointPlatformHost}"
echo "### runtime=${runtime}"
echo "### workers=${workers}"
echo "### workerSize=${workerSize}"
echo "### anypointPlatformBaseUri=${anypointPlatformBaseUri}"
echo "### anypointEnv=${anypointEnv}"
echo "### autodiscovery=${autodiscovery}"
echo "### pomBuildingZip=${pomBuildingZip}"
echo "### pomJarFile=${pomJarFile}"
echo "### pomPackaging=${pomPackaging}"
echo "### pomBuildingZip/pomJarFilepomPackaging=${pomBuildingZip}/${pomJarFile}${pomPackaging}"
echo "###                          ###"
echo "################################"
echo ""
echo "Listing files on current folder"
ls

resultlist=$(anypoint-cli runtime-mgr cloudhub-application list --username="${mulesoftuse}" --password="${mulesoftpassword}" --organization="${organizationId}" --environment="${pomEnvName}" --host="${anypointPlatformHost}" --output=table | grep ${pomApplicationName})

previousDeployStatus=$(anypoint-cli runtime-mgr cloudhub-application list --username="${mulesoftuse}" --password="${mulesoftpassword}" --organization="${organizationId}" --environment="${pomEnvName}" --host="${anypointPlatformHost}" | grep ${pomApplicationName} | awk '{print $3}' )

echo "RESULTLIST: ${resultlist}"
echo "Previous Deploy Status of App: ${previousDeployStatus}"

if [ "$previousDeployStatus" != "" ] 
then
        echo "UPDATE API IN CLOUDHUB"
		anypointCliCommand='modify'
else
		echo "DEPLOY API IN CLOUDHUB"
		anypointCliCommand='deploy'
fi

#Setting layer name
apilayer=''
if [[ ${pomApplicationName} == *'eapi'* ]]
then
  apilayer='Experience'
elif [[ ${pomApplicationName} == *'sapi'* ]]
then
  apilayer='System'
elif [[ ${pomApplicationName} == *'papi'* ]]
then
  apilayer='Process'
fi
echo $apilayer

#Setting file path
pathAndNameOfJarFile=''
#Changed for phase 2
#if [[ ${pomEnvName} == 'UAT' || ${pomEnvName} == 'PRO' ]]
if [[ ${pomEnvName} == 'PRO' || ${pomEnvName} == 'PRO' ]]
then
	pathAndNameOfJarFile=${pomJarFile}${pomPackaging}
else
	pathAndNameOfJarFile=${pomBuildingZip}/${pomJarFile}${pomPackaging}
	echo "Listing files on folder with jar to be deployed"
	ls ${pomBuildingZip}
fi

echo "Path of file to be deployed: ${pathAndNameOfJarFile}"
echo "Checking if file exists..."
if [[ -f "${pathAndNameOfJarFile}" ]]
then
    echo "File exists on the filesystem."
else
	echo "File does NOT exist on the filesystem!"
	echo "Stopping pipeline..."
	exit 1
fi

#Deploying
anypoint-cli runtime-mgr cloudhub-application ${anypointCliCommand} --username="${mulesoftuse}" --password="${mulesoftpassword}" --organization="${organizationId}" --environment="${pomEnvName}" --host="${anypointPlatformHost}" --runtime "${runtime}" --workers "${workers}" --workerSize "${workerSize}" --property "anypoint.platform.platform_base_uri:${anypointPlatformBaseUri}" --property "anypoint.platform.client_id:${anypointPlatformClientId}" --property "anypoint.platform.client_secret:${anypointPlatformClientSecret}" --property "mule.env:${anypointEnv}" --property "mule.autodiscoveryID:${autodiscovery}" --property "anypoint.platform.visualizer.layer:${apilayer}" --property "encrypt.key.secure.files:${encryptKeySecureFiles}" ${pomApplicationName} "${pathAndNameOfJarFile}"

echo "API is ${anypointCliCommand}ing... Please wait..."
start_time=$(date +%s)
sleep 60

#If API was stopped, start the API
if [[ ${previousDeployStatus} == 'UNDEPLOYED' ]]
then
  echo "API ${pomApplicationName} was Stopped. Starting! Please wait..."
  anypoint-cli runtime-mgr cloudhub-application start --username="${mulesoftuse}" --password="${mulesoftpassword}" --organization="${organizationId}" --environment="${pomEnvName}" --host="${anypointPlatformHost}" ${pomApplicationName}
  sleep 60
fi

#Checking
maxtimeoutsec=maxtimeoutmin*60
nbmaxloop=maxtimeoutsec/15
nbloop=0
while :
do
	deployStatus=$(anypoint-cli runtime-mgr cloudhub-application list --username="${mulesoftuse}" --password="${mulesoftpassword}" --organization="${organizationId}" --environment="${pomEnvName}" --host="${anypointPlatformHost}" | grep ${pomApplicationName} | awk '{print $3}' )
	echo " "
	echo $deployStatus
	case $deployStatus in
		STARTED)
			echo "Application started!"
			break
			;;
		DEPLOYING)
			echo "Application is still deploying. Waiting 15s and checking again..."
			;;
		FAILED)
			echo "There was a problem deploying the application. Please check the logs."
			exit 1
			;;
		DEPLOYMENT_FAILED)
			echo "There was a problem deploying the application. Please check the logs."
			exit 1
			;;
		*)
			echo "Status=${deployStatus}"
			nbloop++
			if [ $nbloop -gt $nbmaxloop]
			then
				echo "Time out"
				exit 1
			fi
	esac
	end_time=$(date +%s)
	elapsed=$(( end_time - start_time ))
	eval "echo Elapsed time: $(date -ud "@$elapsed" +'%M min %S sec')"
	sleep 15
done
end_time=$(date +%s)
elapsed=$(( end_time - start_time ))
eval "echo Elapsed time: $(date -ud "@$elapsed" +'%M min %S sec')"
