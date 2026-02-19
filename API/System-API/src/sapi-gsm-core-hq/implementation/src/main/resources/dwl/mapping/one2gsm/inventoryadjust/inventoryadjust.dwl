%dw 2.0
output application/java
---
/*
 * File: /sapi-gsm-core-hq/src/main/resources/dwl/mapping/one2gsm/inventoryadjust/inventoryadjust.dwl
 * Action: Inventory Adjust 
 * Description: This is the mapping from ONENETWORK to GSM
 * Query: /sapi-gsm-core-hq/src/main/resources/queries/inventoryadjust/inventoryadjust-insert.sql
 * 2023-03-27 Adri
 */
payload.payload map {
"enterprise_name": $."#EnterpriseName",
"org_name": $."OrganizationName",
"site_name": $."SiteName",
"location_name": $."LocationName",
"item_ent_name": $."ItemEnterpriseName",
"item_name": $."ItemName",
"ext_item_name": $."ExternalItemName",
"prog_ent_name": $."ProgramEnterpriseName",
"prog_name": $."ProgramName",
"lot_number": $."LotNumber",
"lot_owner": $."LotOwner",
"singleton_ent_name": $."SingletonEnterpriseName",
"serial_no": $."SerialNo",
"ext_serial_no": $."ExtSerialNo",
"qty_amount": $."QtyAmount",
"qty_uom": $."QtyUOM",
"operation_date": $."OperationDate",
"reason_code_name": $."ReasonCodeName",
"comments": $."Comments",
"expiry_date": $."ExpiryDate",
"receipt_date": $."ReceiptDate",
"status": $."Status",
"override": $."Override",
"units_per_package": $."UnitsPerPackage",
"condition_code": $."ConditionCode",
"owner_code": $."OwnerCode",
"purpose_code": $."PurposeCode",
"ext_doc_number": $."ExternalDocNumber",
"singleton_number": $."SingletonNumber",
"posting_date": $."PostingDate",
"vendor_ent_name": $."VendorEnterpriseName",
"vendor_org_name": $."VendorOrganizationName",
"vendor_name": $."VendorName",
"customer_ent_name": $."CustomerEnterpriseName",
"customer_org_name": $."CustomerOrganizationName",
"customer_name": $."CustomerName",
"person_id": $."PersonId",
"lot_inst_ent_name": $."LotInstanceEnterpriseName",
"lot_inst_num": $."LotInstanceNumber",
"extra_attributes": $."ExtraAttributes",
"sublocation": $."Sublocation",
"run_id_one": payload.runId,
"process_flag": "N", 
}