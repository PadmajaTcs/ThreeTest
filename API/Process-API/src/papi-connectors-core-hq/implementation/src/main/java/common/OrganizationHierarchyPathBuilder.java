package common;
import java.util.*;
import com.google.gson.Gson;
import org.json.JSONArray;
import org.json.JSONObject;
/*
 *  Leonardo Fernandes 01-07-2024
 *  added java class responsible to calculate Orgpath, this piece of code 
 *  is a copy from the same class located in papi-bms-core
 */
public class OrganizationHierarchyPathBuilder {
    static class Node {
        String shortCode;
        String OrgIdParent;
        String organizationId;
        String region;
        String defaultCostCenter;
        boolean budgetCenterFlag;
        List<Node> children;
        
        public Node (String shortCode, String OrgIdParent, String organizationId, boolean budgetCenterFlag, String region, String defaultCostCenter) {
            this.shortCode = shortCode;
            this.OrgIdParent = OrgIdParent;
            this.organizationId = organizationId;
            this.budgetCenterFlag = budgetCenterFlag;
            this.region = region;
            this.defaultCostCenter = defaultCostCenter;
            this.children = new ArrayList<>();
        }
    }

    private static Map<String,Node> nodeMap;

    public static List buildOrgPath(Object obj) {
        List<Node> nodes = new ArrayList<>();
        List<String> stringList = new ArrayList<>();
        List<Object> finalList = new ArrayList<>();
        
        if (obj == null )return finalList;
        
        JSONArray organizations = convertInput(obj);
        
        if (organizations.length()==0) return finalList;
        
        // Create nodes list
        for (int i = 0; i < organizations.length(); i++) {
    		JSONObject jsonObject = organizations.getJSONObject(i);
			nodes.add(new Node(getFieldValue(jsonObject,"shortCode"), getFieldValue(jsonObject,"OrgIdParent"), getFieldValue(jsonObject,"organizationId"), jsonObject.getBoolean("budgetCenterFlag"), getFieldValue(jsonObject,"region"), getFieldValue(jsonObject,"defaultCostCenter")));
        }
        
        nodeMap = new HashMap<>();

        for (Node node1 : nodes) {
            nodeMap.put(node1.organizationId, node1);
        }
        	
        for (int i = 0; i < organizations.length(); i++) {
        	
        	boolean stopProcessing = false;
    		JSONObject jsonObject = organizations.getJSONObject(i);
    		JSONObject finalObject = jsonObject;
    		
    		// If the node has shortCode value null
    		if(getFieldValue(jsonObject,"shortCode").equals("null")) {
    			Object object = convertJSONObjectToObject(finalObject); 
    			finalList.add(object);
    		} 
    		
    		// If the node has budgetCenterFlag = TRUE or it is the root, return the short code
    		else if(jsonObject.getBoolean("budgetCenterFlag") || getFieldValue(jsonObject,"OrgIdParent").equals("null") || getFieldValue(jsonObject,"orgSubType").equals("Major Office")|| getFieldValue(jsonObject,"orgSubType").equals("UN Agency")) {
    			stringList.add(getFieldValue(jsonObject,"shortCode").replace("_", "/"));
    			finalObject.put("orgPath", getFieldValue(jsonObject,"shortCode").replace("_", "/"));
    			Object object = convertJSONObjectToObject(finalObject); 
    			finalList.add(object);
            } else {
	        	Node leafNode = new Node(getFieldValue(jsonObject,"shortCode"), getFieldValue(jsonObject,"OrgIdParent"), getFieldValue(jsonObject,"organizationId"), jsonObject.getBoolean("budgetCenterFlag"), getFieldValue(jsonObject,"region"), getFieldValue(jsonObject,"defaultCostCenter"));        
		        Node flagNode = findFlagNode(leafNode, nodes);
		        Node rootNode = buildHierarchy(nodes);
		
		        List<Node> pathNodes = new ArrayList<>();
		        // No budgetCenterFlag = TRUE case
		       if (flagNode == null) {
		            buildReversePath(pathNodes, leafNode, rootNode, nodes);
		        }
		       // Parent is in different region case
		        else if (flagNode == leafNode) {
		            List<Node> newNodes = new ArrayList<>();
		            newNodes.add(leafNode);
		            int index = leafNode.defaultCostCenter.indexOf(" "); 
		            if (leafNode.defaultCostCenter != null && index != -1) {
		            	
		            	String defaultPath =  leafNode.defaultCostCenter.substring(0, leafNode.defaultCostCenter.indexOf(" "));
		            	 Node defaultNode = new Node(defaultPath, "123", leafNode.OrgIdParent, false, "","null");
				         newNodes.add(defaultNode);
			             buildReversePath(pathNodes, leafNode, defaultNode, newNodes);
		            }
		            else {
		            	finalObject.put("orgPath", getFieldValue(jsonObject,"shortCode").replace("_", "/"));
		    			Object object = convertJSONObjectToObject(finalObject);
		    			finalList.add(object);
		    			stopProcessing = true;
		            }
		            
		        }
		       // Normal case
		        else {
		            buildReversePath(pathNodes, leafNode, flagNode, nodes);
		        }
		        if(stopProcessing == false) {
			        String orgPath = buildPathString(pathNodes, nodes);
			        stringList.add(orgPath);
			        finalObject.put("orgPath",orgPath);
			        Object object = convertJSONObjectToObject(finalObject);
	    			finalList.add(object);
		        }
            }
    		
        }
    	
    	return finalList;
    }
    
    // Convert from Java object to JSON object
    private static JSONArray convertInput(Object obj) {
		Class<? extends Object> c = obj.getClass();
		JSONArray finalArray = new JSONArray();
		int ok = 0;
		
		List<LinkedHashMap<String, Object>> list = (ArrayList<LinkedHashMap<String, Object>>) obj;
		
		for(LinkedHashMap<String, Object> map : list) {
			JSONObject jsonObject = new JSONObject();
			for (Map.Entry<String, Object> entry : map.entrySet()) {
				
				String key = entry.getKey();
				Object value = entry.getValue();
				
				if(key == "orgPath") ok = 1;
				else if(value == null)
					jsonObject.put(key, JSONObject.NULL);
				else
					jsonObject.put(key, value);
			}
			finalArray.put(jsonObject);
		}
		
		return finalArray;
	}

    // Check if json field value is null
    private static String getFieldValue(JSONObject jsonObj, String key) {
    	if(!jsonObj.isNull(key)) return jsonObj.get(key).toString();
    	return "null";
    }
    
    // Convert from JSON object to Java object
    private static Map<String, Object> convertJSONObjectToObject(JSONObject jsonObject) {
    	Map<String, Object> result = new HashMap<>(); 
    	for(String key : jsonObject.keySet()) {
    		Object value = jsonObject.get(key);
    		if(value == JSONObject.NULL) 
    			result.put(key, null);
    		else
    			result.put(key, value);	
    	}

    	return result;
    }
    
    // Return the root of the hierarchy
    private static Node buildHierarchy(List<Node> nodes) {

        Node root = null;

        for (Node node : nodes) {
            if(!nodeMap.containsKey(node.OrgIdParent)) {
                root = node;
            } else {
                Node parent = nodeMap.get(node.OrgIdParent);
                parent.children.add(node);
            }

        }
        return root;
    }

    // Find the node with budgetCenterFlag = TRUE
    private static Node findFlagNode(Node node, List<Node> nodes) {

        if (node == null || (nodeMap.get(node.OrgIdParent) != null && !Objects.equals(nodeMap.get(node.OrgIdParent).region, node.region)) || node.budgetCenterFlag) {
            return node;
        }
        return findFlagNode(nodeMap.get(node.OrgIdParent), nodes);
    }

    // Build the path from the flag node to the leaf node
    private static boolean buildReversePath(List<Node> pathNodes, Node currentNode, Node flagNode, List<Node> nodes) {

        if (currentNode == null || currentNode.OrgIdParent == "null") {
            return false;
        }
        if(currentNode.shortCode != "null") pathNodes.add(currentNode);
        if(currentNode == flagNode && currentNode.OrgIdParent != "null") {
            return true;
        }

        return buildReversePath(pathNodes, nodeMap.get(currentNode.OrgIdParent), flagNode, nodes);
    }

    // Create the path string
    private static String buildPathString(List<Node> pathNodes, List<Node> nodes) {
        StringBuilder pathString = new StringBuilder();

        for(int i = pathNodes.size() - 1; i >= 0; i--) {
            StringBuilder shortCode = new StringBuilder();
            if(pathNodes.get(i).shortCode.length() >= 3 && pathNodes.get(i).shortCode.charAt(2) == '_') {
                shortCode.append(pathNodes.get(i).shortCode.substring(0,2) + "/" + pathNodes.get(i).shortCode.substring(3));
            } else {
                shortCode.append(pathNodes.get(i).shortCode);
            }

            if (i == pathNodes.size() - 1) {
                pathString.append(shortCode);
            } else {
            	try {
                pathString.append(shortCode.substring(3));
                
            	} catch (IndexOutOfBoundsException e) {
            		pathString.append(shortCode);
            	}
            }
            if (i > 0) {
                pathString.append("/");
            }
        }
        return pathString.toString();
    }
}