%dw 2.0
output application/java
/*
 * TODO - Merge all report mappings into one mapping file
 * original version ?
 * 20240524 - jerome carton - removed bold for Details and fix extra characters < and >
 * 20240531 - jerome carton - added application id
 */
ns wd urn:com.workday.report/CR__INT027 //ra
ns rb urn:com.workday.report/CR_INT027b_-_Requisition_lines_to_SPM //rb
ns rc urn:com.workday.report/CR_INT027_-_Purchase_order_lines_to_SPM // rc
ns rd urn:com.workday.report/CR_INT027_-_Supplier_invoice_lines_to_SPM //rd
ns re urn:com.workday.report/CR_INT027e_-_Expense_report_lines_to_SPM //re
var newPayload = (flatten(vars.salesforceEntries)) reduce ($+$) default ""
var reportEntry = payload.Report_Data.Report_Entry
---
{
	"SPM_DocumentName__c": reportEntry.Originating_Transaction, //B12 ask for mapping
	"SPM_DocumentType__c": reportEntry.Originated_Transaction_Type, //B13, which value, there are multiple ones and children
	"SPM_Workday_Grant_ID__c": "which one", //B14 which value, there are multiple ones and children, what about B15 ?
	"SPM_PlanningElement__c": "which one", // B16 which value, there are multiple ones and children
	"SPM_TaskName__c": reportEntry.Top_Task.*ID filter($.@'type' == "Organization_Reference_ID") joinBy "", //B17
	"SPM_TaskNumber__c": newPayload.SPM_TaskNumber__c, //B18
	"SPM_Status__c": reportEntry.me, //B21 - If Ledger= Commitment then "Earmarked" else if Ledger = 'Obligations ' then 'Encumbrance' else if  Ledger = 'Actuals'  then 'Expenditure'
	"SPM_ExpenditureDate__c": reportEntry.Budget_Date, //B23
	"Currency": reportEntry.Transaction_Currency.*ID filter($.@'type' == "Currency_ID") joinBy "", //B25 - send functional currency based on company.
	"SPM_Obligation_Amount": reportEntry.Base_Amount, //B26
	"SPM_Commitment_Amount": "", //B27
	"SPM_Actual_Amount": reportEntry., //B28
	"SPM_ExternalID__c": reportEntry.Line_ID, //B30
	"Name": "",//B31
	"SPM_Description__c": "", //B32
	"SPM_FundingSource__r.ID": "" //B33
}