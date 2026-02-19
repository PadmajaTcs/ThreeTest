import requests
import json
import sys
import os


if len(sys.argv) < 7:
    print(
        "Usage: python deploy-api-manager.py <jar_version> <organizationId> <fileName> <mulesoftUser> <mulesoftPassword> <environmentId>")
    sys.exit(1)

jar_version = sys.argv[1]
organizationId = sys.argv[2]
fileName = sys.argv[3]
mulesoftUser = sys.argv[4]
mulesoftPassword = sys.argv[5]
environmentId = sys.argv[6]


def update_api_manager_and_set_autodiscovery_id_as_pipeline_var():
    app_name = get_title()
    token_auth = login_valid()

    print("Searching", app_name, "on API Manager")
    if is_api_on_api_manager(token_auth, app_name):
        print(app_name, "found on API Manager")
        auto_disc_id = get_autodiscovery_id(token_auth, app_name)
        print(app_name, "has autodiscoveryId:", auto_disc_id)
        update_api_version_on_api_manager(token_auth, app_name, auto_disc_id)
    else:
        print(app_name, "NOT found on API Manager")
        auto_disc_id = create_api_on_api_manager(token_auth, app_name)

    set_var_on_pipeline_for_auto_discovery_id(auto_disc_id)


def get_headers(token_auth, is_content_type=True):
    headers = {
        'Authorization': 'Bearer ' + token_auth,
    }
    if is_content_type:
        headers['Content-type'] = 'application/json'
    return headers


def get_base_apis_url():
    return f"https://eu1.anypoint.mulesoft.com/apimanager/api/v1/organizations/{organizationId}/environments/{environmentId}/apis"


def get_apis_from_api_manager(token_auth, app_name, is_active):
    url = get_base_apis_url() + f"?ascending=false&limit=20&offset=0&sort=createdDate&assetId={app_name}"
    if is_active:
        url += "&filters=active"

    return requests.get(url, headers=get_headers(token_auth, False))


def get_title():
    if not os.path.isfile(fileName):
        print(f"Error: The file '{fileName}' does not exist.")
        sys.exit(1)
    with open(fileName) as f:
        lines = f.readlines()
        for line in lines:
            x = line.find("title:")
            if x >= 0:
                line = line.replace(' ', '')
                line = line.replace('title:', '')
                line = line.replace('\n', '').replace('\r', '')
                return line.strip()
    print("Error: No 'title:' found in the file.")
    sys.exit(1)


def login_valid():
    url = "https://eu1.anypoint.mulesoft.com/accounts/login"
    payload = f'username={mulesoftUser}&password={mulesoftPassword}'
    headers = {
        'Content-Type': 'application/x-www-form-urlencoded',
    }
    response = requests.post(url, headers=headers, data=payload)
    response.raise_for_status()
    response_json = response.json()
    return response_json['access_token']


def is_api_on_api_manager(token_auth, app_name):
    return get_autodiscovery_id(token_auth, app_name) != "0"


def get_autodiscovery_id(token_auth, app_name):
    response = get_apis_from_api_manager(token_auth, app_name, is_active=True)
    response.raise_for_status()
    data_dict = response.json()

    if data_dict.get('total') == 0:
        # try again without active
        response = get_apis_from_api_manager(token_auth, app_name, is_active=False)
        response.raise_for_status()
        data_dict = response.json()
        if data_dict.get('total') == 0:
            print('No API instance found on API Manager')
            return "0"

    return str(data_dict['assets'][0]['apis'][0]['id'])


def update_api_version_on_api_manager(token_auth, app_name, auto_disc_Id):
    print(f"Updating Asset Version on API Manager instance of {app_name} to version: {jar_version}")
    url = get_base_apis_url() + "/" + str(auto_disc_Id)
    payload = json.dumps({
        "assetVersion": jar_version
    })
    print("Payload: Update asset version on API Manager instance of", app_name)
    print(payload)
    response = requests.patch(url, headers=get_headers(token_auth), data=payload)
    response.raise_for_status()
    print("Response: Update asset version on API Manager instance of", app_name)
    print(response.text)


def create_api_on_api_manager(token_auth, app_name):
    print(f"Creating API Manager instance of {app_name}, version: {jar_version}")
    url = get_base_apis_url()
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
            "assetId": app_name,
            "groupId": organizationId,
            "version": jar_version
        },
        "technology": "mule4"
    })
    print("Payload: Create asset version on API Manager instance of", app_name)
    print(payload)

    response = requests.post(url, headers=get_headers(token_auth), data=payload)
    print("Response: Create asset version on API Manager instance of", app_name)
    print(response.text)

    response.raise_for_status()
    response_json = response.json()
    autodiscovery = response_json['endpoint']['apiId']
    print('Autodiscovery:', str(autodiscovery))
    return autodiscovery


def set_var_on_pipeline_for_auto_discovery_id(autodiscovery):
    print('Setting Autodiscovery ID as Pipeline variable:')
    print(f"##vso[task.setvariable variable=autodiscovery]{autodiscovery}")


update_api_manager_and_set_autodiscovery_id_as_pipeline_var()
