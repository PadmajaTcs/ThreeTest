%dw 2.0
/*
 * 20250708 - purbayan saha - initial file drafted for int1033
 * 20250716 - purbayan saha - updated null check condition
 * 20250806 - purbayan saha - added new field
 * 20250808 - soumallya dutta - updated field mapping
 * 20251218 -ankush goel- truncate deliver to location id
 */
output application/json
import * from dw::core::Strings
var header = vars.workdayPayload.Report_Data.Report_Entry
var line = vars.workdayPayload.Report_Data.Report_Entry.*Purchase_Order_Line
---
flatten(line map (lineItem) -> 
	lineItem.*Purchase_Order_Line_Distributions map(item,index) -> {
	    "CURRENCY_AMOUNT": item.Split_Line_Amount,
	    "PO_DIST_REF_ID": item.Split_Line_Reference_ID,
	    "QUANTITY_ORDERED": item.Quantity,
	    "DELIVER_TO_LOCATION_NAME": header.Deliver_To_Location_ID first 60,
	    "RATE_DATE": item.Rate_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"} default null,
	    "GL_ENCUMBERED_DATE": item.GL_Encumbered_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"} default null,
	    "EXPENDITURE_TYPE": item.Expenditure_Type,
	    "PROJECT_ACCOUNTING_CONTEXT": "Y",
	    "EXPENDITURE_ITEM_DATE": item.Expenditure_Item_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"} default null,
	    "PROJECT_NUMBER": item.Project_ID,
	    "TASK_NUMBER": item.Task_Number,
	    "AWARD_NUMBER": item.Award_Number,
	    "EXPENDITURE_ORGANIZATION_ID": header.Expenditure_Organization_ID,
	    "PR_DIST_REF_ID": item.Requistion_Split_Line_Reference_ID,
	    "UNIT_REFERENCE": item.Unit_Reference,
	    "MAJOR_CATEGORY": lineItem.Spend_Category,
	    "MINOR_CATEGORY": item.Minor_Spend_Category,
	    "CREATION_DATE": vars.creationDate,
	    "CREATED_BY": header.Created_By,
	    "LAST_UPDATED_BY": header.Last_Updated_By,
	    "BP_EVENT_ID": header.Event_WID,
	    "PO_NUMBER": header.Document_Number,
	    "PO_LINE_REF_ID": lineItem.PO_Line_Reference_ID,
	    "BATCH_ID": vars.batchId
})