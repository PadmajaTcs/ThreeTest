import os
import sys
import re
import json
import requests
import zipfile
from pathlib import Path

#to test: py deploy-api-spec-phase4.py "3f50a308-b636-4db8-84be-c62ad0c4dd31" "sapi-sap-core-hq" "" "specify mulesoft_user" "specify mulesoft_password"
print("deploy-api-spec-phase4.py started")

ANYPOINT_BASE_URL = os.getenv("anypoint.platform.platform_base_uri", "https://eu1.anypoint.mulesoft.com")
first_deployment = os.getenv("first_deployment", "no")


if len(sys.argv) < 6:
    print("Usage: python deploy-api-spec.py> <organizationId> <asset_name> <fileName> <mulesoftUser> <mulesoftPassword>")
    sys.exit(1)

print("read parameters")
organization_id = sys.argv[1]
asset_name = sys.argv[2]
file_name = sys.argv[3]
mulesoft_user = sys.argv[4]
mulesoft_password = sys.argv[5]
print(f"asset_name: {asset_name}")

def login_valid(user, password):
    url = f"{ANYPOINT_BASE_URL}/accounts/login"
    payload = f'username={user}&password={password}'
    headers = {'Content-Type': 'application/x-www-form-urlencoded'}
    response = requests.post(url, headers=headers, data=payload)
    response.raise_for_status()
    print(response)
    response_obj = response.json()
    return response_obj['access_token']


def get_current_version(name, token):
    """
    Returns the current version (e.g., '1.2.3') for the first matching asset
    """
    if first_deployment == "yes":
        return "1.0.0"
    LIMIT = 100
    offset = 0
    url = f"{ANYPOINT_BASE_URL}/graph/api/v1/graphql"
    headers = {
        'Authorization': f'Bearer {token}',
        'Content-Type': 'application/json'
    }
    all_assets = []
    while True:
        print("offset", offset)
        query = {
            "query": f"""
            {{
            assets(query: {{
                searchTerm: "\\"{name}\\""
                types: ["rest-api"]
                limit: {LIMIT}
                offset: {offset}
            }}) {{
                assetId
                version
            }}
            }}
            """
        }
        print (query)
        response = requests.post(url, json=query, headers=headers)
        response.raise_for_status()
        data = response.json()
        if "errors" in data:
            print("GraphQL errors:", data["errors"])
            sys.exit(1)
        assets = data.get("data", {}).get("assets", [])
        if not assets:
            break
        names = [item.get('assetId') for item in assets]
        unique_names = list(set(names))
        print("Found names:", unique_names)
        versions = [item.get('version') for item in assets]
        print("Found versions:", versions)
        all_assets.extend(assets)
        offset += LIMIT
    # Extract versions
    # Function to convert version string to tuple of integers
    def version_tuple(v):
        return tuple(int(x) for x in v.split('.'))
    # Get the latest version
    latest_version = max(all_assets, key=lambda x: version_tuple(x['version']))
    # Print the result
    print("Latest version:", latest_version['version'])

    return latest_version['version']

    #return data[0].get('version')


def parse_version(version_str):
    match = re.match(r'^(\d+)\.(\d+)\.(\d+)$', version_str.strip())
    if not match:
        raise ValueError(f"Invalid version format: '{version_str}'. Expected 'x.y.z'.")
    return tuple(map(int, match.groups()))


def bump_version(version_str, bump_type="patch"):
    major, minor, patch = parse_version(version_str)

    if bump_type == "major":
        major += 1
        minor = 0
        patch = 0
    elif bump_type == "minor":
        minor += 1
        patch = 0
    else:  # default: patch
        patch += 1

    return f"{major}.{minor}.{patch}"


def zip_current_directory(zip_output='design.zip'):
    """Creates a zip file of the current directory, excluding existing .zip files."""
    zip_path = Path(zip_output)
    with zipfile.ZipFile(zip_path, 'w', zipfile.ZIP_DEFLATED) as design_zip:
        for folder, subfolders, files in os.walk('.'):
            for file in files:
                if file.endswith('.zip'):
                    continue
                full_path = Path(folder) / file
                rel_path = full_path.relative_to('.')
                design_zip.write(full_path, rel_path)


def get_dependencies():
    deps_file = Path('exchange.json')
    if not deps_file.is_file():
        print("Error: 'exchange.json' not found.")
        sys.exit(1)
    with deps_file.open() as exchange_file:
        exchange_file_json = json.load(exchange_file)
    deps = exchange_file_json.get('dependencies', {})
    print("Dependencies of other modules:", json.dumps(deps))
    return json.dumps(deps)


def valid_exist_asset(token_auth, name):
    url = f"{ANYPOINT_BASE_URL}/exchange/api/v1/assets?search={name}"
    headers = {'Authorization': f'Bearer {token_auth}'}
    response = requests.get(url, headers=headers)
    response.raise_for_status()
    return '[]' != response.text


def publish_asset(token_auth, version_str, asset_name, group_id):
    print(f"{asset_name} -> v{version_str}")
    url = f"{ANYPOINT_BASE_URL}/exchange/api/v1/assets"
    major_part = version_str.split('.')[0]

    payload = {
        'organizationId': group_id,
        'groupId': group_id,
        'assetId': asset_name,
        'mainFile': file_name,
        'version': version_str,
        'name': asset_name,
        'dependencies': get_dependencies(),
        'classifier': 'raml',
        'apiVersion': f"v{major_part}"
    }
    files = [
        ('asset', ('design.zip', open('design.zip', 'rb'), 'application/octet-stream'))
    ]
    headers = {'Authorization': f'Bearer {token_auth}'}

    response = requests.post(url, headers=headers, data=payload, files=files)
    print(response.text)
    print(response.status_code)
    print(response)
    return response.status_code


def was_publish_successful(response_code):
    if str(response_code).startswith("2"):
        print("-> Asset successfully published to Exchange.")
    else:
        print("-> FAILED to publish asset to Exchange. Check logs for more details.")
        sys.exit(1)


def main():
    print("main started")

    token = login_valid(mulesoft_user, mulesoft_password)
    print("Logged into MuleSoft successfully.")

    current_version = get_current_version(asset_name, token)
    print(f"Current version found: {current_version}")

    bump_type = os.environ.get('BUMP_TYPE', 'patch').lower()
    if bump_type not in ['major', 'minor', 'patch']:
        bump_type = 'patch'
    print(f"BUMP_TYPE set to: {bump_type}")

    new_version = bump_version(current_version, bump_type)
    print(f"New version: {new_version}")

    zip_current_directory()
    print("Zip current directory")

    does_exist = valid_exist_asset(token, asset_name)
    print(f"Asset exists? {does_exist}")

    response_code = publish_asset(token, new_version, asset_name, organization_id)
    was_publish_successful(response_code)


if __name__ == "__main__":
    main()
