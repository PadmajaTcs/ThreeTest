%dw 2.0
/*
 * 20250618 - ramya shenoy - initial file drafted for 103 AA+
 * 20250709 - sakshi chaurasia - initial file drafted for 103 AA+
 * 20250908 - ramya shenoy - updated mapping for pooled awards CR#4003 and updated field names
 * 20250911 - ramya shenoy - mapping update as requested by CEM
 * 20250915 - ramya shenoy - mapping update for pooled award ID
 * 20250917 - ramya shenoy - mapping update requested by CEM
 * 20250919 - ramya shenoy - mapping update for Responsible Organization requested by CEM
 * 20250925 - sakshi chaurasia - mapping update for pooled award id
 * 20250929 - sakshi chaurasia - mapping addition for award id in case of update
 * 20251027 - Paraschiv Marius - add function for mapping regarding the funding source
 * 20251027 - Paraschiv Marius - update the mapping regarding the award close date
 * 20251028 - Paraschiv Marius - eliminate the prefixes regarding total agreement data
 * 20251031 - Paraschiv Marius - update the mapping conditions regarding total amount
 * 20251103 - Paraschiv Marius - add new fields mapping regarding the data levy
 * 20251106 - Paraschiv Marius - update the mapping total regarding the cem award
 * 20251113 - Paraschiv Marius - update the format data type for creation and update date
 * 20260107 - Alex Stan - update mapping for LAST_UPDATE_DATE, LAST_UPDATED_BY_EMAIL, CREATED_BY_EMAIL, CREATION_DATE
*/
var propertyValue = vars.eventQueryParams.propertyValue
var eventType = vars.eventQueryParams.eventType
fun names(substr, oct) = if(substr != null and sizeOf(substr) > oct) 
    substring(substr, 0, oct) else substr
import * from dw::core::Strings
import * from dw::core::Periods
output application/java
---
payload map ((item, index) -> {
  "CEM_INTERFACE_ID": vars.batchId,
  "LAST_UPDATE_DATE": ((now() as DateTime {format: "yyyy-MM-dd'T'HH:mm:ss.SSSX"} >> 'CET') as String {format: "dd-MMM-yyyy HH:mm:ss"}),
  "LAST_UPDATED_BY_EMAIL": if (item.cemAargscteammemberR.FederationIdentifier != null)
  			item.cemAargscteammemberR.FederationIdentifier
  		else 
  			item.lastmodifiedby.FederationIdentifier,
  "CREATED_BY_EMAIL": if (item.cemAargscteammemberR.FederationIdentifier != null)
  			item.cemAargscteammemberR.FederationIdentifier
  		else 
  			item.createdby.FederationIdentifier,
  "CREATION_DATE": ((now() as DateTime {format: "yyyy-MM-dd'T'HH:mm:ss.SSSX"} >> 'CET') as String {format: "dd-MMM-yyyy HH:mm:ss"}),
  "AWARD_SHORT_NAME": item.name,
  "AWARD_FULL_NAME": item.cemAwardlongtitleC,
  "AWARD_START_DATE": item.cemStartdateC as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
  "AWARD_END_DATE": item.cemEnddateC as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
  "AWARD_CLOSE_DATE": if (!isBlank(item.cemAwardcloseddateC))
        item.cemAwardcloseddateC as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"}
    else
        (item.cemEnddateC + years(5)) as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
  "AWARD_PURPOSE_CODE": upper(item.cemAwardpurposeC),
  "AWARD_MANAGER_EMAIL": item.cemAwardmanagerR.FederationIdentifier,
  "AWARD_ADMINISTRATOR_EMAIL": item.cemAwardadministratorR.FederationIdentifier,
  "AWARD_ORGANIZATION_ID": (substringAfter(item.whoResponsiblewhoorganizationR.CEM_WhoRegionalOfficeExternalId__c, "CEM_INT_")) as Number default null ,
  "FUNDING_SOURCE_ID": (substringAfter(item.cemContributorR.External_ID__c, 'CEM_CTR_')) as Number default null,
  "FUNDING_SOURCE_AWARD_NUM": names(item.cemDonorreferencenumberC, 30),
  "ALLOWABLE_SCHEDULE": item.cemPscpercentC,
  "BILLING_TERM":
    if (propertyValue == false)
      "IMMEDIATE"
    else
      null,
  "AWARD_FORM": item.cemAwardformC,
  "AGREEMENT_CURRENCY": item.currencyisocode,
  "AWARD_AMOUNT_LC": item.cemAmountC,
  "AWARD_CLASSIFICATION":
    (if(item.recordtype.Name == "Award (Standard)" or (item.recordtype.Name == "Award (Single)") or (item.recordtype.Name == "Award (Allocation)"))
      "Standard"
    else if(item.recordtype.Name == "Award (Pool)")
      "Pooled"
    else if(item.recordtype.Name == "Award (Source)")
      "Source"
    else
      null),
  "RESPONSIBLE_ORGANIZATION": item.whoResponsiblewhoorganizationR.'Name',
  "UMBRELLA_GRANT_GROUPING":
    if (!(item.cemUmbrellaGrantGroupingC == null))
      "UGG_" ++ item.cemUmbrellaGrantGroupingC
    else if (!(item.cemEnvelopeR.Name == null))
      "ENV_" ++ item.cemEnvelopeR.Name
    else
      null,
  "DONOR_AGMT_TRACK_REF_NUMBER": item.cemProposaltrackingnumberC,
  "TOTAL_AGREEMENT_AMOUNT_LC": if(item.cemFundingopportunityR.CEM_UmbrellaGrant__r.Amount != null)
		item.cemFundingopportunityR.CEM_UmbrellaGrant__r.Amount
   else if (item.cemEnvelopeR.CEM_Contribution_Amount__c != null)
		item.cemEnvelopeR.CEM_Contribution_Amount__c
   else 
		item.cemFundingopportunityR.Amount,
    LEVY_DUE: item.cemFundingopportunityR.CEM_1UnLevy__c match {
        case 'Relevant' -> "Yes" case 'Not Relevant' -> 'No'
        else -> null },
    LEVY_AMOUNT_LC: item.cemFundingopportunityR.CEM_1UnLevyAmount__c,
  "AGREEMENT_TYPE": item.cemFundcategoryC,
  "POOLED_AWARD_ID": if(item.recordtype.Name == "Award (Source)") item.cemPoolR.External_ID__c else null,
  "EVENT_TYPE": if(eventType == "CEM_Award_Creation") "CREATE" else "UPDATE",
  "AWARD_ID":   if((item.recordtype.Name == "Award (Pool)") and (eventType == "CEM_Award_Update")) item.externalIdC else null 
})