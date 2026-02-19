%dw 2.0
/*
 * 20250618 -soumallya dutta-  initial draft for INT-1030
 * 20250628 -soumallya dutta-  Updated for default values and date format INT-1030
 * 20250628 - soumallya dutta - lookup added from dwl
 * 20250703 -soumallya dutta-  rate date modified
 * 20250704 -soumallya dutta-  dataweave formatting for rate_date
 * 20250908 - purbayan saha - lookup reference updated
 * 20250704 -soumallya dutta-  mapping fix for PROCUREMENT_TYPE,PR_TYPE
 * 20250716 -soumallya dutta- procurement type lookup reference
 * 20251218 -ankush goel- truncate deliver to location id
 */
output application/json
import * from dw::core::Strings
var RequisitionCategory = payload.Report_Data.Report_Entry.Requisition_Category
---
[{
	DELIVER_TO_REQUESTOR_ID: payload.Report_Data.Report_Entry.Requester_ID,
	AUTHORIZATION_STATUS: payload.Report_Data.Report_Entry.Requisition_Status default null,
	DELIVER_TO_LOCATION_ID: payload.Report_Data.Report_Entry.Consignee_Location_Name first 60 default null,
	PREPARER_ID: payload.Report_Data.Report_Entry.Preparer_ID default null,
	PR_TYPE: payload.Report_Data.Report_Entry.Requisition_Category default null,
	PROCUREMENT_TYPE: if (RequisitionCategory == "SERVICES") (p('dwlLookup.procurementType.' ++ (payload.Report_Data.Report_Entry.Requisition_Type))) default null
	else payload.Report_Data.Report_Entry.Requisition_Type  default null,
	RATE_DATE: if ( payload.Report_Data.Report_Entry.Rate_Date != null ) payload.Report_Data.Report_Entry.Rate_Date as Date {
		format: "yyyy-MM-dd"
	} as String {
		format: "dd-MMM-yyyy"
	} default null
else
null,
	SUGGESTED_BUYER_ID: payload.Report_Data.Report_Entry.Sourcing_Buyer_ID default null,
	REQ_NUMBER: payload.Report_Data.Report_Entry.Requisition_Number default null,
	TRANSACTION_TYPE: "CREATE",
	BATCH_ID: payload.Report_Data.Report_Entry.Integration_Event_WID,
	CREATED_BY: payload.Report_Data.Report_Entry.Created_By,
	CREATION_DATE: vars.creationDate,
	LAST_UPDATED_BY: payload.Report_Data.Report_Entry.Last_Updated_By,
	BP_EVENT_ID: payload.Report_Data.Report_Entry.Event_WID,
	SOURCE: "Workday",
	STATUS_FLAG: "N"
}]