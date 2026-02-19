%dw 2.0
output application/json
---
/*
 * File: /papi-bms-scheduler-hq/src/main/resources/dwl/mapping/gsm2one/createpurchaserequisition/cancel-purchase-order-map.dwl
 * Action: Cancel PO
 * Description: The file is used to map from GSM to One Network
 * 				We will use the following queries
 * 					queries/gsm2one/createpurchaseorder/cancel_purchase_order_select.sql
 * 20230412 - Jerome Carton: Added 8 fields: RequestScheduleAction, Ship From Address Street 1, Ship From Address Street 2, Ship From Address City, Ship From Address State, Ship From Address Zip, Ship From Address Country, Ext Ship From Site Name
 * 20230615 - Jerome Carton: User Story 66568. Adding new fields in the mapping: ship_to_site_ent_name, ship_to_site_org_name and ship_to_site_name
 * 20230724 - Jerome Carton: User Story N/A. Adding new field in the mapping: Line Type
 * 20230926 - Jerome Carton: Apply fix from Phase 1 (20230426) Fix "Requisition Line Number" to "Requisition Line Line Number"
 * 20230926 - Jerome Carton: Apply another fix from Phase 1 (20230421) Fix element.LINE_REQUESTING_ORG_ENT_NAM to element.LINE_REQUESTING_ORG_ENT_NAME
 */
payload map (element, index) -> {
"#* Action Name": 				  element.P_ACTION,
"* Owning Org Enterprise Name":     element.OWNING_ORG_ENT_NAME,
"* Owning Org Name":     element.OWNING_ORG_NAME,
"* Vendor Name":     element.VENDOR_NAME,
"* Ship To Org Enterprise Name":     element.SHIP_TO_ORG_ENT_NAME,
"* Ship To Org Name":     element.SHIP_TO_ORG_NAME,
"* Order Number":     element.PO_NUMBER,
"Ship To Address Street 1":     element.SHIP_TO_ADDR1,
"Ship To Address Street 2":     element.SHIP_TO_ADDR2,
"Ship To Address City":     element.SHIP_TO_CITY,
"Ship To Address State":     element.SHIP_TO_STATE,
"Ship To Address Zip":     element.SHIP_TO_ZIP,
"Ship To Address Country":     element.SHIP_TO_COUNTRY,
"* Trans Mode Name":     element.MODE_OF_SHIPMENT,
"Ship To Site Enterprise Name":							element.SHIP_TO_SITE_ENT_NAME,
"Ship To Site Organization Name": 						element.SHIP_TO_SITE_ORG_NAME,
"Ship To Site Name": 									element.SHIP_TO_SITE_NAME,
"FOB Code":     element.FOB_CODE_ONE,
"FOB Point":     element.FOB_POINT_ONE,
"* Request Delivery Date":     element.DELIVERY_DATE,
"Line Number":     element.PO_LINE_NUMBER,
"Generic Item Name":     element.GENERIC_ITEM_NAME,
"Specific Item Name":     element.SPECIFIC_ITEM_NAME,
"Ext Item Name":     element.EXTERNAL_ITEM_NAME,
"* Request Quantity":     element.QUANTITY,
"Unit Price":     element.UNIT_PRICE,
"Quantity UOM":     element.UOM,
"Line Amount":     element.PO_LINE_AMOUNT,
"Currency":     element.EXT_CURRENCY,
"* Is Spot":     element.IS_SPOT,
"Request Schedule Number":     element.REQ_SCHED_NUM,
"Delivery Schedule Number":     element.DEL_SCHED_NUM,
"Order Currency":     element.CURRENCY,
"RequestScheduleAction":     element.REQUEST_SCHEDULE_ACTION,
"Ship From Address Street 1":     element.SHIP_FROM_ADDR1,
"Ship From Address Street 2":     element.SHIP_FROM_ADDR2,
"Ship From Address City":     element.SHIP_FROM_CITY,
"Ship From Address State":     element.SHIP_FROM_STATE,
"Ship From Address Zip":     element.SHIP_FROM_ZIP,
"Ship From Address Country":     element.SHIP_FROM_COUNTRY,
"Ext Ship From Site Name":     element.EXT_SHIP_FROM_SITE_NAME,
"Requisition Line Line Number": element.ONE_REQUISITION_LINE_NUM,
"Line Requisition Number":     element.LINE_REQUISTION_NUM_ONE,
"Requisition Line Requesting Org Enterprise Name":     element.LINE_REQUESTING_ORG_ENT_NAME,
"Requisition Line Requesting Org Name": 	element.LINE_REQUESTING_ORG_NAME,
"Run Id":								element.RUN_ID as String,
"Line reference":						element.LINE_REF,
"Line Type": 							element.LINE_TYPE
}
