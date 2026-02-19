%dw 2.0
output application/java
import * from dw::core::Strings
ns wd urn:com.workday.report/CR__INT027
//var sfEntries = (flatten(vars.salesforceEntries)) reduce ($+$) default ""
var reportEntry = payload.Report_Data.Report_Entry
---
{
	"SPM_DocumentName__c": reportEntry.Originating_Transaction withMaxSize 255, //B12 ask for mapping
	"SPM_DocumentType__c": reportEntry.Originated_Transaction_Type.*ID[?($.@"type"  == "Journal_Source_ID")] joinBy (""), //B13, which value, there are multiple ones and children
	"SPM_Workday_Grant_ID__c": reportEntry.Grant.*ID[?($.@"type"  == "Grant_ID")] joinBy (""), //B14 which value, there are multiple ones and children, what about B15 ?
	"SPM_PlanningElement__c": vars.topTaskID, //in the design document from query B17, "Target Objects" sheet
	"SPM_Status__c": reportEntry.Ledger.*ID[?($.@"type"  == "Ledger_Reference_ID")] joinBy ("")  match {
	    case value if value contains "Commitment" -> "Earmarked"
	    case value if value contains "Obligations" -> "Encumbrance"
	    case value if value contains "Actuals" -> "Expenditure"
	    else -> ""
	}, //B21 - If Ledger= Commitment then "Earmarked" else if Ledger = 'Obligations ' then 'Encumbrance' else if  Ledger = 'Actuals'  then 'Expenditure'
	"SPM_ExpenditureDate__c": if (!isBlank(reportEntry.Budget_Date)) reportEntry.Budget_Date as Date {format: "yyyy-MM-ddXXX"} as String {format: "yyyy-MM-dd"} else "", //B23
	"Currency": reportEntry.Transaction_Currency.*ID filter($.@'type' == "Currency_ID") joinBy "", //B25 - send functional currency based on company.
	({
	    (reportEntry.Ledger.*ID[?($.@"type"  == "Ledger_Reference_ID")] joinBy ("") match {
		    case value if value contains "Commitment" -> "SPM_Commitment_Amount"
		    case value if value contains "Obligations" -> "SPM_Obligation_Amount"
		    case value if value contains "Actuals" -> "SPM_Actual_Amount"
		    else -> ""
		}): reportEntry.Base_Amount
	}),
	"SPM_ExternalID__c": reportEntry.Line_ID, //B30
	"Name": reportEntry.Line_Memo withMaxSize 80,//B31
	"SPM_Description__c": reportEntry.Line_Memo withMaxSize 255, //B32
	"SPM_FundingSource__r.ID": vars.fundingSourceId, //B33
    "Project": reportEntry.Project.*ID[?($.@"type"  == "Project_ID")] joinBy (""),
	"Top_Task": reportEntry.Top_Task.*ID[?($.@"type"  == "Custom_Organization_Reference_ID")] joinBy ("") ,
	"Spend_Category_as_Worktag": reportEntry.Spend_Category_as_Worktag.*ID[?($.@"type"  == "Spend_Category_ID")] joinBy ("")
}