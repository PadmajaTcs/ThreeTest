%dw 2.0
output application/json
import * from dw::core::Strings
/*
 * 20250618 -soumallya dutta-  initial draft for INT-1031
 * 20250630 -soumallya dutta-  mapping fields update, date format change for INT-1031
 * 20250710 -soumallya dutta-  Added subheaders.subheader in the mapping for PROCUREMENT_TYPE,REQ_NUMBER
 * 20250714 -soumallya dutta-  Added looping over subheaders
 * 20250715 -soumallya dutta-  Added iteration over subheader
 * 20251218 -ankush goel- truncate deliver to location id
 */
var reqHeaders = payload.Request_Header.Sub_Headers.*Sub_Header
---
reqHeaders map (subHeader) -> {
 DELIVER_TO_REQUESTOR_ID: payload.Request_Header.Responsible_Officer_Worker_ID,
  AUTHORIZATION_STATUS: payload.Request_Header.Requisition_Status,
  DELIVER_TO_LOCATION_ID: payload.Request_Header.Consignee_Location_Name first 60,
  PREPARER_ID: payload.Request_Header.Preparer_ID,
  HEADER_ATTRIBUTE1: payload.Request_Header.Request_Type,
  PROCUREMENT_TYPE: subHeader.Purpose_Code_Name,
  RATE_DATE: (subHeader.Lines.Line.Exchange_Rate_Date as  Date {format: "yyyy-MM-dd"}) as String {format: "dd-MMM-yyyy"} default null,
  SUGGESTED_BUYER_ID: subHeader.Lines.Line.Sourcing_Buyer_Worker_ID,
  REQ_NUMBER: subHeader.Requisition_Number,
  TRANSACTION_TYPE: "CREATE",
  BATCH_ID: payload.Request_Header.Run_WID,
  CREATED_BY: payload.Request_Header.Responsible_Officer_Worker_ID,
  LAST_UPDATED_BY: payload.Request_Header.Responsible_Officer_Worker_ID,
  BP_EVENT_ID: payload.Request_Header.Event_WID,
  SOURCE: "Extend",
  PR_TYPE: "Goods",
  STATUS_FLAG: "N",
  CREATION_DATE: vars.creationDate

}