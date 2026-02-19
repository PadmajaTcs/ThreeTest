%dw 2.0
output application/java
import * from dw::core::Strings
ns wd urn:com.workday.report/CR_INT027_-_Purchase_order_lines_to_SPM
//var sfEntries = (flatten(vars.salesforceEntries)) reduce ($+$) default ""
var reportEntry = payload.Report_Data.Report_Entry
---
{
	"SPM_DocumentName__c ": reportEntry.Purchase_Order_Line_group.Originating_Transaction withMaxSize 255, //B59, which value, there are multiple ones and children
	"SPM_DocumentType__c": reportEntry.Purchase_Order_Line_group.Originating_Transaction_Type, //B60 which value, there are multiple ones and children, what about B15 ?
	"SPM_Workday_Grant_ID__c": reportEntry.Purchase_Order_Line_group.Grant.*ID[?($.@"type"  == "Grant_ID")] joinBy (""), // B61 which value, there are multiple ones and children
	"SPM_PlanningElement__c": vars.topTaskID, //in the design document from query B17, "Target Objects" sheet
	"SPM_Status__c": reportEntry.Ledger match {
	    case value if value contains "Commitment" -> "Earmarked"
	    case value if value contains "Obligations" -> "Encumbrance"
	    case value if value contains "Actuals" -> "Expenditure"
	    else -> ""
	}, //B36 ask for mapping
	"SPM_ExpenditureDate__c": if (!isBlank(reportEntry.Purchase_Order_Line_group.Budget_Date)) reportEntry.Purchase_Order_Line_group.Budget_Date as Date {format: "yyyy-MM-ddXXX"} as String {format: "yyyy-MM-dd"} else "", //B67
	"Currency": reportEntry.Purchase_Order_Line_group.Transaction_Currency.*ID filter($.@'type' == "Currency_ID") joinBy "", //B73
	({
	    (reportEntry.Ledger match {
		    case value if value contains "Commitment" -> "SPM_Commitment_Amount"
		    case value if value contains "Obligations" -> "SPM_Obligation_Amount"
		    case value if value contains "Actuals" -> "SPM_Actual_Amount"
		    else -> ""
		}): reportEntry.Purchase_Order_Line_group.Base_Amount
	}),
	"SPM_ExternalID__c": reportEntry.Purchase_Order_Line_group.Line_ID, //B74
	"Name": reportEntry.Purchase_Order_Line_group.Line_Memo withMaxSize 80, //B76
	"SPM_Description__c": reportEntry.Purchase_Order_Line_group.Line_Memo withMaxSize 255, //B75
	"SPM_FundingSource__r.ID": vars.fundingSourceId, //B77
    "Project": reportEntry.Purchase_Order_Line_group.Project.*ID[?($.@"type"  == "Project_ID")] joinBy (""),
	"Top_Task": reportEntry.Purchase_Order_Line_group.Top_Task.*ID[?($.@"type"  == "Custom_Organization_Reference_ID")] joinBy ("") ,
	"Spend_Category_as_Worktag": reportEntry.Purchase_Order_Line_group.Spend_Category_as_Worktag.*ID[?($.@"type"  == "Spend_Category_ID")] joinBy ("")
}