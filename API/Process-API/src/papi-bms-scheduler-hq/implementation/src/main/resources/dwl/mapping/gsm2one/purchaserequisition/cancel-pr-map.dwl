%dw 2.0
output application/json
---
/*
 * File: /papi-bms-scheduler-hq/src/main/resources/dwl/mapping/gsm2one/purchaserequisition/cancel-pr-map.dwl
 * Action: Cancel PR
 * Description: The file is used to map from GSM to One Network
 * 				We will use the following queries
 * 					queries/gsm2one/purchaserequisition/purchaserequisition_cancel_pr_select.sql
 * 
 * PLEASE NOTE THAT TODAY THE FLOW IN /papi-bms-scheduler-hq/src/main/mule/gsm2one/purchaserequisition/sync-cancel-pr.xml IS NOT IMPLEMENTED.
 * SO, IT IS NOT USED TODAY
 */
payload map (element, index) -> {
"Action Name":                          "OMS.CancelPR",
"Purchasing Org Enterprise Name":       "World Health Organization",
"Purchasing Org Name":                  "World Health Organization",
"Requesting Org Enterprise Name":       element."REQUESTING_ORG_ENT_NAME",
"Requesting Org Name":                  element."REQUESTING_ORG_NAME",
"Requisition Number":                   element."EXT_REGISTRATION_NUM",
"Requisition Type":                     element."REQUISITION_TYPE_ONE",
"Requested Delivery Date":			    element.GOODS_REQUIRED_DATE as DateTime default "null",
"Line Number":                          element."LINE_REF",
"Quantity Amount":                      element."QUANTITY",
"Quantity UOM":                         element."UOM",
//"Comments":                             element."??",
"Ext Requisition Number":               element."REGISTRATION_NUM",
"Line Ext Ship To Site Name":           element.DESCRIPTION,
"Line Ship To Address Street 1": 		element.ADDRESS_LINE1,
"Line Ship To Address Street 2": 		element.ADDRESS_LINE2 ++ element.ADDRESS_LINE3 default null,
"Line Ship To Address City": 			element.TOWN,
"Line Ship To Address State": 			element.STATE,
"Line Ship To Address Zip": 			element.POSTAL_CODE,
"Line Ship To Address Country": 		element.COUNTRY
}
