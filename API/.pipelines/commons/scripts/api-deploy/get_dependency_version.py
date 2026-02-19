import sys
import xml.etree.ElementTree as ET
import os


def get_version_from_pom():
    """
    Usage: python get_dependency_version.py <artifact_id_to_look_for>
    """

    if len(sys.argv) < 2:
        print("Usage: python get_dependency_version.py <artifactId>")
        sys.exit(1)

    artifact_id_search = sys.argv[1]
    pom_file = "pom.xml"

    print(f"Check if file '{pom_file}' exists.")
    if not os.path.isfile(pom_file):
        print(f"Error: File '{pom_file}' does not exist.")
        sys.exit(1)

    # The default POM has an XML namespace. Defining a namespace map for searching.
    ns = {'mvn': 'http://maven.apache.org/POM/4.0.0'}

    tree = ET.parse(pom_file)
    root = tree.getroot()

    dependency_nodes = root.findall(".//mvn:dependency", ns)

    found_version = None

    for dep in dependency_nodes:
        art_elem = dep.find("mvn:artifactId", ns)
        if art_elem is not None and art_elem.text.strip() == artifact_id_search:
            ver_elem = dep.find("mvn:version", ns)
            if ver_elem is not None:
                found_version = ver_elem.text.strip()
                break

    if not found_version:
        print(
            f"Error: No dependency with artifactId='{artifact_id_search}' found, or missing <version>.")
        sys.exit(1)

    print(f"Found version for '{artifact_id_search}': {found_version}")

    print(f"##vso[task.setvariable variable=jar_version;isOutput=true]{found_version}")


get_version_from_pom()
