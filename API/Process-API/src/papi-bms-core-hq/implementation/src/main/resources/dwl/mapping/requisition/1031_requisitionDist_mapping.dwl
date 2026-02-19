%dw 2.0
/*
 * 20250618 -soumallya dutta-  initial draft for INT-1031
 * 20250630 -soumallya dutta-  mapping fields update, date format change for INT-1031
 * 20240703- soumallya dutta-  mapping fields changes
 * 20240710- soumallya dutta-  Mapping change from splitFunding to Funding_Split
 * 20240715- soumallya dutta-   Mapping fields update CURRENCY_UNIT_PRICE, DIST_QUANTITY
 * 20250725- shubham singh - Mapping field update PR_DIST_REF_ID
 * 20250725- soumallya dutta - Mapping field update EXPENDITURE_ORGANIZATION_ID
 */
var reqHeaders = vars.originalPayload.Request_Header.Sub_Headers.*Sub_Header
var requestHeader =  vars.originalPayload.Request_Header
output application/json  
---
flatten(flatten(reqHeaders map ((reqHeader, index) -> reqHeader.Lines.*Line map ((line, index) -> line.Funding_Splits.*Funding_Split map ((split, index) -> {
      PROJECT_NUMBER: split.Funding_Project_Reference_ID default null,
      TASK_NUMBER: split.Funding_Workplan_Task_Reference_ID default null,
      AWARD_NUMBER: split.Funding_Award_Reference_ID default null,
      EXPENDITURE_TYPE: line.Expenditure_Type default null,
      EXPENDITURE_ORGANIZATION_ID: vars.originalPayload.Request_Header.Responsible_Officer_Cost_Center_Name,
      EXPENDITURE_ITEM_DATE: (line.Requested_Delivery_Date as Date {format: "yyyy-MM-dd"}) as String {format: "dd-MMM-yyyy"} default null,
      GL_DATE: (split.Funding_GL_Date as Date {format: "yyyy-MM-dd"}) as String {format: "dd-MMM-yyyy"} default null,
      DIST_CURRENCY_AMOUNT: split.Split_Amount default null,
      CURRENCY_UNIT_PRICE: line.Unit_Cost_Amount  default null,
      DIST_QUANTITY: split.Split_Quantity default null,
      PR_DIST_REF_ID: split.Split_Reference_ID default (line.Line_Reference_ID default null),
      BATCH_ID: requestHeader.Run_WID,
      BP_EVENT_ID: requestHeader.Event_WID,
      PR_LINE_REF_ID: line.Line_Reference_ID,
      REQ_NUMBER: reqHeader.Requisition_Number default null,
      MAJOR_CATEGORY: "",
      MINOR_CATEGORY: "",
      CREATION_DATE: vars.creationDate
    }))))) filter ($ != null)