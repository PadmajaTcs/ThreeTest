%dw 2.0
output application/java
import * from dwl::commons::gsm2one::OneCommons
---
/*
 * File: /papi-bms-scheduler-hq/src/main/resources/dwl/mapping/gsm2one/purchaserequisition/approve-pr-line.dwl
 * Action: Approve PR line
 * Description: Not used anymore
 */
{
"#* Action Name": 				            payload.P_ACTION,
"Purchasing Org Enterprise Name":       payload.PURCHASING_ORG_ENT_NAME,
"Purchasing Org Name":                  payload.PURCHASING_ORG_NAME,
"* Requesting Org Enterprise Name": 	    payload.REQUESTING_ORG_ENT_NAME,
"* Requesting Org Name": 	                payload.REQUESTING_ORG_NAME,
"* Requisition Number": 			        payload.REQUISTION_NUM_ONE,
"Line Number": 		                    payload.REQUISTION_LINE_NUM_ONE,
"Item Name": 		                    payload.SPEC_ITEM_NAME_ONE,
"Generic Item Name": 			        payload.GEN_ITEM_NAME_ONE,
"Item Enterprise Name": 			    payload.SPEC_ITEM_ENT_NAME_ONE,
"Generic Item Enterprise Name": 		payload.GEN_ITEM_ENT_NAME_ONE,
"Line Ext Ship To Site Name": 			payload.LINE_SHIP_TO_SITE_NAME_ONE,
"Line Ship To Address Street 1": 		payload.LINE_SHIP_SITE_ADDR1_ONE,
"Line Ship To Address Street 2": 		payload.LINE_SHIP_SITE_ADDR2_ONE,
"Line Ship To Address City": 			payload.LINE_SHIP_SITE_CITY_ONE,
"Line Ship To Address State": 			payload.LINE_SHIP_SITE_STATE_ONE,
"Line Ship To Address Zip": 			payload.LINE_SHIP_SITE_ZIP_ONE,
"Line Ship To Address Country": 		payload.LINE_SHIP_SITE_COUNTRY_ONE,
"Ext Requisition Number":          		payload.EXT_REGISTRATION_NUM,
"External Registration Line Number":    payload.EXT_REQUISITION_NUM_GSM,
"External Requisition Line number":		payload.EXT_REQUISITION_LINE_NUM_GSM,
"Run Id":								payload.RUN_ID,
"Line reference":						payload.LINE_REF,
"Requisition Type": 					"Requisition" 
}