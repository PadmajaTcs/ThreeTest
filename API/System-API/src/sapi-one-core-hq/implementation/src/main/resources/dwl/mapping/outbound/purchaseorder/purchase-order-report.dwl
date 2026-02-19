%dw 2.0
import * from dw::core::Strings
output application/json
---
/*
 * File: /sapi-one-core-hq/src/main/resources/dwl/mapping/outbound/purchaseorder/purchase-order-report.dwl
 * Actions: Create/Revise PO
 * 		    Cancel PO
 * Description: From OneNetwork result file into GSM table
 * 				We will use that mapping to transform the csv file into a Payload that will be sent to PAPI-BMS. PAPI-BMS will send it to SAPI-GSM
 * 				  --> /sapi-gsm-core-hq/src/main/mule/purchaseorder/report-purchaseorder.xml
 *				The insert query will be /sapi-gsm-core-hq/src/main/resources/queries/purchaseorder/purchase_order_status_insert.sql
 * 
 * 20230411 - Jerome Carton: Added 3 fields: Is Expedite, Planner Notes and External Doc Number
 * 				Fields were added in /sapi-gsm-core-hq/src/main/resources/queries/purchaseorder/purchase_order_status_insert.sql as well
 * 20230412 - Jerome Carton: Added 8 fields: RequestScheduleAction, Ship From Address Street 1, Ship From Address Street 2, Ship From Address City, Ship From Address State, Ship From Address Zip, Ship From Address Country, Ext Ship From Site Name
 * 20230615 - Jerome Carton: User Story 66568. Adding new fields in the mapping: ship_to_site_ent_name, ship_to_site_org_name and ship_to_site_name
 * 20230724 - Jerome Carton: User Story N/A. Adding new field in the mapping: Line Type
 */
payload map
{
"status_flag":							vars.fileStatus,
"error_line_num": $."#Error Line No",
"error_desc": $."Error Description",
"p_action": $."* Action Name",
"owning_org_ent_name": $."* Owning Org Enterprise Name",
"owning_org_name": $."* Owning Org Name",
"vendor_name": $."* Vendor Name",
"ship_from_org_ent_name": $."Ship From Org Enterprise Name",
"ship_from_org_name": $."Ship From Org Name",
"ship_to_org_ent_name": $."* Ship To Org Enterprise Name",
"ship_to_org_name": $."* Ship To Org Name",
"po_number": $."* Order Number",
"ship_to_addr1": $."Ship To Address Street 1",
"ship_to_addr2": $."Ship To Address Street 2",
"ship_to_city": $."Ship To Address City",
"ship_to_state": $."Ship To Address State",
"ship_to_zip": $."Ship To Address Zip",
"ship_to_country": $."Ship To Address Country",
"ship_from_addr1": $."Ship From Address Street 1",
"ship_from_addr2": $."Ship From Address Street 2",
"ship_from_city": $."Ship From Address City",
"ship_from_state": $."Ship From Address State",
"ship_from_zip": $."Ship From Address Zip",
"ship_from_country": $."Ship From Address Country",
"mode_of_shipment": $."* Trans Mode Name",
"ship_to_site_ent_name": $."Ship To Site Enterprise Name",
"ship_to_site_org_name": $."Ship To Site Organization Name",
"ship_to_site_name": $."Ship To Site Name",
"fob_code_one": $."FOB Code",
"fob_point_one": $."FOB Point",
"delivery_date": $."* Request Delivery Date",
"po_line_number": $."Line Number",
"generic_item_name": $."Generic Item Name",
"specific_item_name": $."Specific Item Name",
"external_item_name": $."Ext Item Name",
"external_item_desc": $."Ext Item Desc",
"quantity": $."* Request Quantity",
"unit_price": $."Unit Price",
"uom": $."Quantity UOM",
"po_line_amount": $."Line Amount",
"ext_currency": $."Currency",
"planner_code_one": $."Planner Code",
"is_spot": $."* Is Spot",
"bill_to_addr1": $."Bill To Address Street 1",
"bill_to_addr2": $."Bill To Address Street 2",
"bill_to_city": $."Bill To Address City",
"bill_to_state": $."Bill To Address State",
"bill_to_zip": $."Bill To Address Zip",
"bill_to_country": $."Bill To Address Country",
"consignee_addr1": $."Purchasing Address Street 1",
"consignee_addr2": $."Purchasing Address Street 2",
"consignee_city": $."Purchasing Address City",
"consignee_state": $."Purchasing Address State",
"consignee_zip": $."Purchasing Address Zip",
"consignee_country": $."Purchasing Address Country",
"req_sched_num": $."Request Schedule Number",
"del_sched_num": $."Delivery Schedule Number",
"is_emergency": $."Is Emergency",
"is_expedite": $."Is Expedite",
"inco_terms": $."Inco Terms",
"ext_ship_to_site_name": $."Ext Ship To Site Name",
"ext_ship_from_site_name": $."Ext Ship From Site Name",
"requisition_num_one": $."Requisition Number",
"requesting_org_ent_name": $."Requisition Requesting Org Enterprise Name",
"requesting_org_name": $."Requisition Requesting Org Name",
"po_total_amount": $."Total Amount",
"currency": $."Order Currency",
"request_schedule_action":     $."RequestScheduleAction",
"ext_po_creation_date": $."Ext Creation Date",
"planner_notes": $."Planner Notes",
"notes_to_vendor": $."Vendor Notes",
"po_approval_date": $."Buyer Order Approval Date",
"inco_terms_location": $."Inco Terms Location",
"item_enterprise_name": $."Item Enterprise Name",
"one_requisition_line_num": $."Requisition Line Line Number",
"line_requistion_num_one": $."Line Requisition Number",
"line_requesting_org_ent_name": $."Requisition Line Requesting Org Enterprise Name",
"line_requesting_org_name": $."Requisition Line Requesting Org Name",
"line_weight_amount": $."Line Weight Amount",
"line_weight_uom": $."Line Weight UOM",
"line_volume_amount": $."Line Volume Amount",
"line_volume_uom": $."Line Volume UOM",
"request_ship_date": $."Request Ship Date",
"country_of_manufacturing": $."Country Of Manufacturing",
"external_doc_num": $."External Doc Number",
"line_ref": $."Line reference",
"line_type": $."Line Type",
"run_id":	vars.runId,
"file_name":	vars.fileName,
}
