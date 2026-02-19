import requests
import json
import sys
import os

# Reading arguments from Pipeline
major = sys.argv[1]
minor = sys.argv[2]
version = sys.argv[3]
organizationId = sys.argv[4]
fileName = sys.argv[5]
mulesoftUser = sys.argv[6]
mulesoftPassword = sys.argv[7]
environmentId = sys.argv[8]

def updateApiManagerAndSetAutodiscoveryIdAsPipelineVar():
    appName = getTitle()
    tokenAuth = loginValid()
    autoDiscId = "0"
    print("Searching " + appName + " on API Manager")
    if isApiOnApiManager(tokenAuth, appName):
        print(appName + " found on API Manager")
        autoDiscId = getAutodiscoveryId(tokenAuth, appName)
        print(appName + " on API Manager has the following autodiscoveryId: " + autoDiscId)
        updateApiVersionOnApiManager(tokenAuth, appName, autoDiscId)
    else:
        print(appName + " NOT found on API Manager")
        autoDiscId = createApiOnApiManager(tokenAuth, appName)
    setVarOnPipelineForAutoDiscoveryId(autoDiscId)
    return 'ok'

######
# Aux Functions
##
def getHeaders(tokenAuth, isContentType):
    headers = {
      'Authorization': 'Bearer ' + tokenAuth,
    }
    if isContentType:
        headers['Content-type'] = 'application/json'
    return headers

def getBaseUrl():
    return "https://eu1.anypoint.mulesoft.com/apimanager/api/v1/organizations/"+organizationId+"/environments/"+environmentId+"/apis"

def getVersion():
    return major + "." + minor + "." + version

def getApisFromApiManager(tokenAuth, appName, isActive):
    url = getBaseUrl() + "?ascending=false&limit=20&offset=0&sort=createdDate&assetId="+appName
    if isActive:
        url = url + "&filters=active"
    payload={}
    return requests.request("GET", url, headers=getHeaders(tokenAuth, False), data=payload)


######
# Main Functions
##
def getTitle():
    if os.path.isfile(fileName):
        with open(fileName) as f:
            lines = f.readlines()
            for ii in lines:
                x = ii.find("title:")
                if x >= 0:
                    ii = ii.replace(' ','')
                    ii = ii.replace('title:','')
                    ii = ii.replace('\n', ' ').replace('\r', '')
                    ii = ii.strip()
                    return ii
    else:
        print(f'The file {fileName} does not exist')   
    return 1

def loginValid():
    url = "https://eu1.anypoint.mulesoft.com/accounts/login"
    payload='username=' + mulesoftUser +'&password=' + mulesoftPassword
    headers = {
        'Content-Type': 'application/x-www-form-urlencoded',
    }
    responseJson = json.loads(requests.request("POST", url, headers=headers, data=payload).text)
    return responseJson['access_token']
    
def isApiOnApiManager(tokenAuth, appName):
    return 0 != getAutodiscoveryId(tokenAuth, appName)
 
def getAutodiscoveryId(tokenAuth,appName):
    response = getApisFromApiManager(tokenAuth, appName, True)
    data = response.text
    dataDict = json.loads(data)
    if dataDict['total'] == 0:
        response = getApisFromApiManager(tokenAuth, appName, False)
        data = response.text
        dataDict = json.loads(data)
        if dataDict['total'] == 0:
            print('No API instance found on API Manager')
            return 0
    return str(dataDict['assets'][0]['apis'][0]['id'])
   
def updateApiVersionOnApiManager(tokenAuth, appName, autoDiscId):
    print("Updating Asset Version on API Manager instance of " + appName + " to version: " + getVersion())
    url = getBaseUrl()+"/"+str(autoDiscId)
    payload = json.dumps({
        "assetVersion": getVersion()
    })
    print("Paylod: Update asset version on API Manager instance of " + appName)
    print(payload)
    response = requests.request("PATCH", url, headers=getHeaders(tokenAuth, True), data=payload)    
    print("Response: Update asset version on API Manager instance of " + appName)
    print(response.text)

def createApiOnApiManager(tokenAuth, appName):
    print("Creating API Manager instance of " + appName + ", version: " + getVersion())
    url = getBaseUrl()
    payload = json.dumps({
        "endpoint": {
        "deploymentType": "CH",
        "isCloudHub": True,
        "muleVersion4OrAbove": True,
        "proxyUri": None,
        "referencesUserDomain": None,
        "responseTimeout": None,
        "type": "raml",
        "uri": None
      },
      "providerId": None,
      "instanceLabel": None,
      "spec": {
        "assetId": appName,
        "groupId": organizationId,
        "version": getVersion()
      },
      "technology": "mule4"
    })
    print("Paylod: Create asset version on API Manager instance of " + appName)
    print(payload)

    response = requests.request("POST", url, headers=getHeaders(tokenAuth, True), data=payload)
    
    print("Response: Update asset version on API Manager instance of " + appName)
    print(response.text)
    
    responseJson = json.loads(response.text)
    autodiscovery = responseJson ['endpoint']['apiId']
    print('Autodiscovery: ' + str(autodiscovery))
    return autodiscovery

def setVarOnPipelineForAutoDiscoveryId(autodiscovery):
    print('Setting Autodiscovery id as Pipeline variable')
    print("##vso[task.setvariable variable=autodiscovery]",autodiscovery)

updateApiManagerAndSetAutodiscoveryIdAsPipelineVar()