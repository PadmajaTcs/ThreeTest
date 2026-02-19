import requests
import json
import sys
import os
import zipfile

# Reading arguments from Pipeline
major = sys.argv[1]
minor = sys.argv[2]
version = sys.argv[3]
organizationId = sys.argv[4]
fileName = sys.argv[5]
mulesoftUser = sys.argv[6]
mulesoftPassword = sys.argv[7]

#Debug purposes only. Use carefully
# print('Program arguments: ', sys.argv)

design_zip = zipfile.ZipFile('design.zip', 'w')

for folder, subfolders, files in os.walk('.'):

  for file in files:
    if not file.endswith('.zip'):
      design_zip.write(os.path.join(folder, file), os.path.relpath(os.path.join(folder,file), '.'), compress_type = zipfile.ZIP_DEFLATED)

design_zip.close()

def mainPublish(major, minor, version, groupid, nameraml):
    print ("1. Getting Application name")
    nameApplication = getTitle(nameraml)
    print ("1. -> " + nameApplication)
    
    print ("2. Getting Auth Token")
    tokenAuth = loginValid()
    print ("2. -> ok")
    
    print ("3. Validating asset Exists")
    responseExistAsset = validExistAsset(tokenAuth, nameApplication)
    print ("3. -> " + str(responseExistAsset))
    
    print ("4. Publishing asset")
    responseCreateAsset = publishAsset(tokenAuth, major, minor, version, nameApplication, groupid, nameraml)

    wasPublishSuccessful(responseCreateAsset)
    
def getTitle(nameraml):
    with open(nameraml) as f:
        lines = f.readlines()
        for ii in lines:
            x = ii.find("title:")
            if x >= 0:
                ii = ii.replace(' ','')
                ii = ii.replace('title:','')
                ii = ii.replace('\n', ' ').replace('\r', '')
                ii = ii.strip()
                return ii
    return 1

    
def getDependencies():
    exchangeFile = open('exchange.json')
    exchangeFileJsonObject = json.load(exchangeFile)
    print ("Dependencies of other modules: " + json.dumps(exchangeFileJsonObject['dependencies']))
    return json.dumps(exchangeFileJsonObject['dependencies'])
    
def loginValid():
    url = "https://eu1.anypoint.mulesoft.com//accounts/login"
    payload='username=' + mulesoftUser + '&password=' + mulesoftPassword
    headers = {
        'Content-Type': 'application/x-www-form-urlencoded',
    }
    response = requests.request("POST", url, headers=headers, data=payload)
    print(response)
    responseObj = json.loads(response.text)
    token = responseObj['access_token']
    return token

def validExistAsset(tokenAuth,name):
    url = "https://eu1.anypoint.mulesoft.com//exchange/api/v1/assets?search="+ name
    payload={}
    headers = {
      'Authorization': 'Bearer ' + tokenAuth,
    }
    response = requests.request("GET", url, headers=headers, data=payload)
    searchResult = response.text
    return '[]' != searchResult
    
def publishAsset(tokenAuth, major, minor, version, name, groupid, nameraml):
    print(name + " -> v" + major + "." + minor + "." + version)
    url = "https://eu1.anypoint.mulesoft.com/exchange/api/v1/assets"
    payload={'organizationId': groupid,
    'groupId': groupid,
    'assetId': name,
    'mainFile': fileName,
    'version': major + "." + minor + "." + version,
    'name': name,
    'dependencies': getDependencies(),
    'classifier': 'raml',
    'apiVersion': 'v'+major}
    files=[
      ('asset',('design.zip',open('design.zip','rb'),'application/octet-stream'))
      ]
    headers = {
      'Authorization': 'Bearer ' + tokenAuth,
    }
    response = requests.request("POST", url, headers=headers, data=payload, files=files)
    print(response.text)
    print(response.status_code)
    print(response)
    return response.status_code

def wasPublishSuccessful(responseCode):
    if(str(responseCode).startswith("2")):
        print("-> Asset successfully published to Exchange.")
    else :
        print("-> FAILED to publish asset to Exchange. Check logs for more details.")
        exit(1)

mainPublish(major, minor, version, organizationId, fileName)