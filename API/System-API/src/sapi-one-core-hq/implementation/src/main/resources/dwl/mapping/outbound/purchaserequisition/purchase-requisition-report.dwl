%dw 2.0
import * from dw::core::Strings
fun dateSet(date) = date as String {format: "y-MM-dd hh:m:s"} replace "T" with(" ") default null
output application/json
---
/*
 * File: /sapi-one-core-hq/src/main/resources/dwl/mapping/outbound/purchaserequisition/purchase-requisition-report.dwl
 * Actions: Purchase requisition (Approve line, cancel line, revise). Note that cancel PR is not used
 * Description: From OneNetwork result file into GSM table
 * 				We will use that mapping to transform the csv file into a Payload that will be sent to PAPI-BMS. PAPI-BMS will send it to SAPI-GSM
 * 				 --> /sapi-gsm-core-hq/src/main/mule/purchaserequisition/report-purchaserequisition.xml
 *				The insert query will be /sapi-gsm-core-hq/src/main/resources/queries/purchaserequisition/purchase_requisition_status_insert.sql
 * 
 * 20230712 : Jerome Carton: Added 3 new fields: LineShipToSiteEnterpriseName,LineShipToSiteOrganizationName and LineShipToSiteName
 */
payload map
{
"status_flag" :  vars.fileStatus,
"error_line_num" :  $."#Error Line No",
"error_desc" :  $."Error Description",
"p_action" :  $."* Action Name",
"purchasing_org_ent_name" :  $."Purchasing Org Enterprise Name",
"purchasing_org_name" :  $."Purchasing Org Name",
"requesting_org_ent_name" :  $."* Requesting Org Enterprise Name",
"requesting_org_name" :  $."* Requesting Org Name",
"requistion_num_one" :  $."* Requisition Number",
"requistion_line_num_one" :  $."Line Number",
"requisition_type_one" :  $."Requisition type",
"requested_delivery_date" :  $."Requested Delivery Date",
"gen_item_ent_name_one" :  $."Generic Item Enterprise Name",
"gen_item_name_one" :  $."Generic Item Name",
"spec_item_ent_name_one" :  $."Item Enterprise Name",
"spec_item_name_one" :  $."Item Name",
"quantity" :  $."Quantity Amount",
"ext_registration_num" :  $."Ext Requisition Number",
"line_ship_to_site_name_one" :  $."Line Ext Ship To Site Name",
"line_ship_site_addr1_one" :  $."Line Ship To Address Street 1",
"line_ship_site_addr2_one" :  $."Line Ship To Address Street 2",
"line_ship_site_city_one" :  $."Line Ship To Address City",
"line_ship_site_state_one" :  $."Line Ship To Address State",
"line_ship_site_zip_one" :  $."Line Ship To Address Zip",
"line_ship_site_country_one" :  $."Line Ship To Address Country",
"ship_to_site_ent_name": $."Line Ship To Site Enterprise Name",
"ship_to_site_org_name": $."Line Ship To Site Organization Name",
"ship_to_site_name": $."Line Ship To Site Name",
"cancel_comments" :  $."SCC.RequisitionLine.Comments",
"ext_requisition_num_gsm" :  $."External Registration Line Number",
"ext_requisition_line_num_gsm" :  $."External Requisition Line number",
"line_ref" :  $."Line reference",
"run_id" :  vars.runId,
"file_name" :  vars.fileName,
}
