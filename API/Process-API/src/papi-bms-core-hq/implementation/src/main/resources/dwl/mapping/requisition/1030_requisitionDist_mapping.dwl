%dw 2.0
/*
 * 20250618 -soumallya dutta-  initial draft for INT-1030
 * 20250628 -soumallya dutta-  Updated for default values and date format INT-1030
 * 20250628 -soumallya dutta-  Updated mapping fields format INT-1030
 * 20250703 -soumallya dutta-  dataweave formatting
 */
output application/json
var RequisitionCategory = vars.originalPayload.Report_Data.Report_Entry.Requisition_Category
var requisitionLines = vars.originalPayload.Report_Data.Report_Entry.*Requisition_Line
---
flatten(
    requisitionLines map (line) -> 
        line.*Requisition_Line_Distributions map (dist) -> {
	            BATCH_ID: vars.originalPayload.Report_Data.Report_Entry.Integration_Event_WID,
	            BP_EVENT_ID: vars.originalPayload.Report_Data.Report_Entry.Event_WID,
	            REQ_NUMBER: vars.originalPayload.Report_Data.Report_Entry.Requisition_Number,
	            CREATION_DATE: vars.creationDate,
	            EXPENDITURE_ORGANIZATION_ID: vars.originalPayload.Report_Data.Report_Entry.Expenditure_Organization_ID default null, 
	            PR_LINE_REF_ID: line.Requisition_Line_Reference_ID,
	            MAJOR_CATEGORY: line.Spend_Category default null,
	            MINOR_CATEGORY: dist.Minor_Spend_Category default null,
	            EXPENDITURE_TYPE: dist.Expenditure_Type default null,
	            GL_DATE: (line.GL_Date as  Date {format: "yyyy-MM-dd"}) as String {format: "dd-MMM-yyyy"} default null,
	            PR_DIST_REF_ID: dist.Split_Line_Reference_ID default null,
	            PROJECT_NUMBER:  dist.Project_ID default null,
	            TASK_NUMBER: dist.Task_Number default null,
	            AWARD_NUMBER: dist.Award_Number default null,
	            DIST_CURRENCY_AMOUNT: (dist.Extended_Amount as Number) default null,
	            CURRENCY_UNIT_PRICE: (line.Unit_Cost as Number) default null,
	            DIST_QUANTITY: (dist.Quantity as Number) default null,
	            EXPENDITURE_ITEM_DATE: (dist.Expenditure_Item_Date as  Date {format: "yyyy-MM-dd"}) as String {format: "dd-MMM-yyyy"} default null
        }
)

