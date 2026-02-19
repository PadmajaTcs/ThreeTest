%dw 2.0
output application/java
---
/*
 * File: /sapi-gsm-core-hq/src/main/resources/dwl/mapping/one2gsm/purchaserequisition/purchase-requisition.dwl
 * Action: Purchase requisition
 * Description: The file is used to map date into GSM for the insert query:
 * 					/sapi-gsm-core-hq/src/main/resources/queries/purchaserequisition/purchaserequisition-insert.sql
 * 20230712 : Jerome Carton: Added 3 new fields: LineShipToSiteEnterpriseName,LineShipToSiteOrganizationName and LineShipToSiteName
 */
payload.payload map {
"purpose_code": "WHO", //": $."PurposeCode",
"supply_officer": $."SubmittedForApprovalBy",
"delivery_date": $."RequestedDeliveryDate",
"comments": $."SCC.Requisition.Comments",
"requisition_num_one": $."RequisitionNumber",
"requisition_org_ent_name": $."RequestingOrgEnterpriseName",
"requisition_org_name": $."RequestingOrgName",
"requisition_line_num_one": $."LineNumber",
"line_amount": $."TargetLineAmount",
"quantity": $."QuantityAmount",
"line_comments": $."SCC.RequisitionLine.Comments",
"item_description": $."ItemDescription",
"UOM": $."QuantityUOM",
"line_currency": $."TargetCurrency",
"unit_price": $."TargetPrice",
"item_category": $."ItemCategory",
"consignee_addr1": $."PurchasingAddressStreet1",
"consignee_addr2": $."PurchasingAddressStreet2",
"consignee_city": $."PurchasingAddressCity",
"consignee_state": $."PurchasingAddressState",
"consignee_zip": $."PurchasingAddressZip",
"consignee_country": $."PurchasingAddressCountry",
"specific_item_name": $."ItemName",
"generic_item_name": $."GenericItemName",
"specific_item_ent_name": $."ItemEnterpriseName",
"generic_item_ent_name": $."GenericItemEnterpriseName",
"line_ext_ship_to_site": $."LineExtShipToSiteName",
"line_ext_ship_to_addr1": $."LineShipToAddressStreet1",
"line_ext_ship_to_addr2": $."LineShipToAddressStreet2",
"line_ext_ship_to_city": $."LineShipToAddressCity",
"line_ext_ship_to_state": $."LineShipToAddressState",
"line_ext_ship_to_zip": $."LineShipToAddressZip",
"line_ext_ship_to_country": $."LineShipToAddressCountry",
"ship_to_site_ent_name": $."LineShipToSiteEnterpriseName",
"ship_to_site_org_name": $."LineShipToSiteOrganizationName",
"ship_to_site_name": $."LineShipToSiteName",
"run_id_one": payload.runId,
"process_flag": "N", 
}