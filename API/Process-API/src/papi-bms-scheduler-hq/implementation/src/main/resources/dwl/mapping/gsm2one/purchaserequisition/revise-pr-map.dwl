%dw 2.0
output application/json
---
/*
 * File: /papi-bms-scheduler-hq/src/main/resources/dwl/mapping/gsm2one/purchaserequisition/revise-pr-map.dwl
 * Action: Revise PR
 * Description: The file is used to map from GSM to One Network
 * 				We will use the following queries
 * 					queries/gsm2one/purchaserequisition/purchaserequisition_revise_pr_select_with_run_id.sql
 * 20230712 : Jerome Carton: Added 3 new fields: LineShipToSiteEnterpriseName,LineShipToSiteOrganizationName and LineShipToSiteName
 */
payload map (element, index) -> {
"#* Action Name": 						element.P_ACTION,
"Purchasing Org Enterprise Name":   	element.PURCHASING_ORG_ENT_NAME,
"Purchasing Org Name":              	element.PURCHASING_ORG_NAME,
"* Requesting Org Enterprise Name":   	element.REQUESTING_ORG_ENT_NAME,
"* Requesting Org Name":              	element.REQUESTING_ORG_NAME,
"* Requisition Number":              	element.REQUISTION_NUM_ONE,
"Requisition Type":						element.REQUISITION_TYPE_ONE,
"Requested Delivery Date":				element.REQUESTED_DELIVERY_DATE,
"Line Number":                      	element.REQUISTION_LINE_NUM_ONE,
"Generic Item Enterprise Name": 		element.GEN_ITEM_ENT_NAME_ONE,
"Generic Item Name":                	element.GEN_ITEM_NAME_ONE,
"Item Enterprise Name": 			    element.SPEC_ITEM_ENT_NAME_ONE,
"Item Name":                       	 	element.SPEC_ITEM_NAME_ONE,
"Quantity Amount": 						element.QUANTITY,
"Ext Requisition Number":           	element.EXT_REGISTRATION_NUM,
"Line Ext Ship To Site Name": 			element.LINE_SHIP_TO_SITE_NAME_ONE,
"Line Ship To Address Street 1": 		element.LINE_SHIP_SITE_ADDR1_ONE,
"Line Ship To Address Street 2": 		element.LINE_SHIP_SITE_ADDR2_ONE,
"Line Ship To Address City": 			element.LINE_SHIP_SITE_CITY_ONE,
"Line Ship To Address State": 			element.LINE_SHIP_SITE_STATE_ONE,
"Line Ship To Address Zip": 			element.LINE_SHIP_SITE_ZIP_ONE,
"Line Ship To Address Country": 		element.LINE_SHIP_SITE_COUNTRY_ONE,
"Line Ship To Site Enterprise Name": 	element.SHIP_TO_SITE_ENT_NAME,
"Line Ship To Site Organization Name": 	element.SHIP_TO_SITE_ORG_NAME,
"Line Ship To Site Name": 				element.SHIP_TO_SITE_NAME,
"External Registration Line Number":    element.EXT_REQUISITION_NUM_GSM,
"Run Id":								element.RUN_ID as String,
"Line reference":						element.LINE_REF,
"External Requisition Line number":		element.EXT_REQUISITION_LINE_NUM_GSM,
}
