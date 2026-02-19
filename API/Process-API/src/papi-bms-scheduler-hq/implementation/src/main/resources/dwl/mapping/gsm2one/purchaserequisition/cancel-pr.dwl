%dw 2.0
output application/java
---
/*
 * File: /papi-bms-scheduler-hq/src/main/resources/dwl/mapping/gsm2one/purchaserequisition/cancel-pr.dwl
 * Action: Cancel PR
 * Description: Not used anymore
 */
{
"Action Name":                          "OMS.CancelPR",
"Purchasing Org Enterprise Name":       "World Health Organization",
"Purchasing Org Name":                  "World Health Organization",
"Requesting Org Enterprise Name":       payload."REQUESTING_ORG_ENT_NAME",
"Requesting Org Name":                  payload."REQUESTING_ORG_NAME",
"Requisition Number":                   payload."EXT_REGISTRATION_NUM",
"Requisition Type":                     payload."REQUISITION_TYPE_ONE",
"Requested Delivery Date":			    payload.GOODS_REQUIRED_DATE as DateTime default "null",
"Line Number":                          payload."LINE_REF",
"Quantity Amount":                      payload."QUANTITY",
"Quantity UOM":                         payload."UOM",
//"Comments":                             payload."??",
"Ext Requisition Number":               payload."REGISTRATION_NUM",
"Line Ext Ship To Site Name":           payload.DESCRIPTION,
"Line Ship To Address Street 1": 		payload.ADDRESS_LINE1,
"Line Ship To Address Street 2": 		payload.ADDRESS_LINE2 ++ payload.ADDRESS_LINE3 default null,
"Line Ship To Address City": 			payload.TOWN,
"Line Ship To Address State": 			payload.STATE,
"Line Ship To Address Zip": 			payload.POSTAL_CODE,
"Line Ship To Address Country": 		payload.COUNTRY
}
