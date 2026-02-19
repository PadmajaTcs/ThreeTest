
package common;
import org.json.JSONArray;
import org.json.JSONObject;

import java.util.*;

public class OrganizationHierachyBuilder {
    private static final String DEFAULT_ORGANIZATION = "WHO";
    public static final String SUP_ORG_ID = "supOrgId";
    public static final String ORGANIZATION_ID = "organizationId";
    public static final String BUDGET_CENTER_FLAG = "budgetCenterFlag";
    public static final String SHORT_CODE = "shortCode";
    public static final String ORG_NAME = "orgName";
    public static final String LEVEL_4 = "level4";
    public static final String LEVEL_3 = "level3";
    public static final String LEVEL_1 = "level1";
    public static final String LEVEL_2 = "level2";
    private static Map<String, JSONObject> hardcodedOrganizations;

    //TODO I think we can send directly: List<LinkedHashMap<String, Object>>
    public static List<Map<String, Object>> build(Object obj) {
        System.out.println("build method to create the four level structure has started");

        JSONArray organizations = convertInput(obj);
        System.out.println("The list passed as parameter have the following number of elements: " + organizations.length());
        loadHardcodedOrganizations();
        System.out.println("end of the loadHardcodedOrganizations");
        List<JSONObject> childrenWithoutChildren = loadChildrenWithoutChildren(organizations);
        System.out.println("end of the loadChildrenWithoutChildren");
        List<Map<String, Object>> finalList = new ArrayList<>();
        for (int i = 0; i < childrenWithoutChildren.size(); i++) {
            JSONObject firstChild = childrenWithoutChildren.get(i);
            Map<String, Object> hierarchyObject = loadHierarchy(organizations, firstChild);
            finalList.add(hierarchyObject);
        }
        System.out.println("build method has finished and this is the result: " + (finalList.size()));
        // this method can be un-commented in case there is an issue in the process and we need to debug: printResult(finalList);
        return finalList;
    }
    private static JSONArray convertInput(Object obj) {
        Class<? extends Object> c = obj.getClass();
        // TODO verify if it can be just a map and not a linkedlist instance
        List<LinkedHashMap<String, Object>> list = (ArrayList<LinkedHashMap<String, Object>>) obj;
        // JSONArray is created to facilitate the analysis in java
        return new JSONArray(list);
    }

    /**
     * loads the hierarchy for one element starting from the bottom
     *
     * @param organizations list of ALL organization
     * @param firstChild    the first element of the hierarchy
     * @return complete hierarchy
     */
    private static Map<String, Object> loadHierarchy(JSONArray organizations, JSONObject firstChild) {
        List<JSONObject> hierarchyList = new ArrayList<>();
        hierarchyList.add(firstChild);
        Object parentOrganizationId = firstChild.get(SUP_ORG_ID);
        loadFinalHierarchy(organizations, hierarchyList, parentOrganizationId);
        Map<String, Object> hierarchyObject = getHierarchyObject(hierarchyList);
        //TO DEBUG: System.out.println("hierarchy process has finished for this child: " + firstChild.getString(SHORT_CODE));
        return hierarchyObject;
    }

    private static void loadFinalHierarchy(JSONArray organizations, List<JSONObject> finalList, Object parentOrganizationId) {
        boolean notCompleted = true;
        // here we get the list ordered for one specific parent
        while (notCompleted) {
            for (int i = 0; i < organizations.length(); i++) {
                JSONObject jsonObject = organizations.getJSONObject(i);
                if (jsonObject.get(ORGANIZATION_ID).equals(parentOrganizationId)) {
                    finalList.add(jsonObject);
                    if (jsonObject.isNull(SUP_ORG_ID)) {
                        notCompleted = false;
                    } else {
                        parentOrganizationId = jsonObject.get(SUP_ORG_ID);
                        break;
                    }
                } else if (i == organizations.length() - 1) {
                    // TODO is this case possible?
                    notCompleted = false;
                }
            }
        }
    }

    private static Map<String, Object> getHierarchyObject(List<JSONObject> finalList) {
        Map<String, Object> finalObject = new LinkedHashMap<>();
        JSONObject parent = finalList.get(finalList.size() - 1);
        Map<String, Object> levelOneObject = getLevelOneObject(parent);
        finalObject.put(LEVEL_1, levelOneObject);
        Map<String, Object> levelTwoObject = getLevelTwoObject(parent);
        finalObject.put(LEVEL_2, levelTwoObject);
        List<String> allShortCodes = new ArrayList<>();

        allShortCodes.add(String.valueOf(levelOneObject.get(SHORT_CODE)));
        allShortCodes.add(String.valueOf(levelTwoObject.get(SHORT_CODE)));

        List<Object> level4Objects = new ArrayList<>();
        for (int h = finalList.size() - 2; h > -1; h--) {
            if (finalList.get(h).getBoolean(BUDGET_CENTER_FLAG)) {
                Map<String, Object> levelThreeObject = getLevelThreeObject(finalList.get(h));
                finalObject.put(LEVEL_3, levelThreeObject);
                String shortCodeLevel3 = String.valueOf(levelThreeObject.get(SHORT_CODE));
                allShortCodes.add(shortCodeLevel3);
            } else {
            	String shortCodeFormatted = getShortCodeFormatted(finalList.get(h).getString(SHORT_CODE)).substring(0,2);
                String orgName = finalList.get(h).getString(ORG_NAME);
                allShortCodes.add(shortCodeFormatted);
                level4Objects.add(getLevelFourObject(orgName, allShortCodes));
            }
        }
        finalObject.put(LEVEL_4, level4Objects);
        return finalObject;
    }

    private static List<JSONObject> loadChildrenWithoutChildren(JSONArray candidates) {
        List<JSONObject> childrenNoChildren = new ArrayList<>();
        for (int i = 0; i < candidates.length(); i++) {
            JSONObject candidate1 = candidates.getJSONObject(i);
            boolean noChildren = false;
            for (int j = 0; j < candidates.length(); j++) {
                JSONObject candidate2 = candidates.getJSONObject(j);
                if (!candidate2.isNull(SUP_ORG_ID)
                        && candidate2.get(SUP_ORG_ID).equals(candidate1.get(ORGANIZATION_ID))) {
                    break;
                } else if (j == candidates.length() - 1) {
                    noChildren = true;
                }
            }
            if (noChildren) {
                childrenNoChildren.add(candidate1);
            }
        }
        return childrenNoChildren;
    }

    private static Map<String, Object> getLevelOneObject(JSONObject parent) {
        Map<String, Object> levelOneObject = new HashMap<>();
        JSONObject hardcodedObject = hardcodedOrganizations.get(parent.get(ORGANIZATION_ID));
        if (hardcodedObject != null) {
            levelOneObject.put(SHORT_CODE, getShortCodeFormatted(hardcodedObject.getString(SHORT_CODE)));
            levelOneObject.put(ORG_NAME, hardcodedObject.get(ORG_NAME));
        } else {
            levelOneObject.put(SHORT_CODE, DEFAULT_ORGANIZATION);
            levelOneObject.put(ORG_NAME, parent.get(ORG_NAME));
        }
        return levelOneObject;
    }

    private static String getShortCodeFormatted(String shortCode) {
        return shortCode.replace("-", "~");
    }

    private static Map<String, Object> getLevelTwoObject(JSONObject parent) {
        Map<String, Object> levelTwoObject = new HashMap<>();
        levelTwoObject.put(SHORT_CODE, getShortCodeFormatted(parent.getString(SHORT_CODE)));
        levelTwoObject.put(ORG_NAME, parent.get(ORG_NAME));
        return levelTwoObject;
    }

    private static Map<String, Object> getLevelThreeObject(JSONObject parent) {
        Map<String, Object> levelTwoObject = new HashMap<>();
        levelTwoObject.put(SHORT_CODE, getShortCodeFormatted(parent.getString(SHORT_CODE)).substring(3));
        levelTwoObject.put(ORG_NAME, parent.get(ORG_NAME));
        return levelTwoObject;
    }

    private static Map<String, Object> getLevelFourObject(String orgName, List<String> levelOne) {
        Map<String, Object> levelFour = new HashMap<>();
        levelFour.put(ORG_NAME, orgName);
        levelFour.put(SHORT_CODE, String.join("/", levelOne));
        return levelFour;
    }

    /**
     * internal method used to print the result
     *
     * @param result the result
     */
    private static void printResult(List<Map<String, Object>> result) {
        for (Map<String, Object> object : result) {
            System.out.println(object.toString());
        }
    }

    /**
     * This is the method which load the hardcoded organization for level 1
     */
    private static void loadHardcodedOrganizations() {
        hardcodedOrganizations = new HashMap<>();

        JSONObject icc = new JSONObject();
        icc.put(ORG_NAME, "ICC");
        icc.put(SHORT_CODE, "ICC");
        hardcodedOrganizations.put("853_1000", icc);

        JSONObject unitaid = new JSONObject();
        unitaid.put(ORG_NAME, "UNITAID");
        unitaid.put(SHORT_CODE, "UTD");
        hardcodedOrganizations.put("951_1000", unitaid);

        JSONObject unaids = new JSONObject();
        unaids.put(ORG_NAME, "UNAIDS");
        unaids.put(SHORT_CODE, "AID");
        hardcodedOrganizations.put("1206_1000", unaids);

        JSONObject iarc = new JSONObject();
        iarc.put(ORG_NAME, "IARC");
        iarc.put(SHORT_CODE, "IAR");
        hardcodedOrganizations.put("RC", iarc);
    }
}
