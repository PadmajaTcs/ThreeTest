%dw 2.0
/*
* INT 27AA - Mapping file Sync expenditure encumbrances
* 20250617 - Marius Paraschiv + Mapping the payload to json output
*/
output application/java
import * from dw::core::Strings
fun expenditureEncumbrances(batch) = ( do {
    fun lines(types) = types match {
        case 'EXP' -> 'Expenditure'
        case 'ENC' -> 'Encumbrance' else -> ''
    }
    var names = if (sizeOf(batch.cmtNumber) > 80) 
        substring(batch.cmtNumber, 0, 80)
    else 
        batch.cmtNumber
    ---
    if (batch != null) {
        SPM_DocumentName__c: batch.cmtNumber,
        SPM_DocumentType__c: batch.documentType,
        SPM_ActualsType__c: batch.registrationTrNumber,
        SPM_ActualsName__c: batch.empSupplName,
        SPM_Workday_Grant_ID__c: batch.awardNumber,
        SPM_PlanningElement__r: {
            SPM_ExternalID__c: (batch.topTaskPosPlanId as String) default null
        },
        SPM_Status__c: lines(batch.lineType),
        SPM_ExpenditureDate__c: batch.expenditureItemDate as Date,
        SPM_Obligations__c: (batch.encumbranceAmount as Number) default null,
        SPM_Actuals__c: (batch.expenditureAmount as Number) default null,
        CurrencyIsoCode: batch.currencyCode,
        SPM_ExternalID__c: (batch.gsmFsLineId as String) default null,
        Name: names,
        SPM_Description__c: batch.description,
        SPM_FundingSource__r: {
            SPM_ExternalID__c: (batch.fsLineId as String) default null
        },
        SPM_ExpenditureOrganization__c: batch.orgName
    }
    else null
})
---
expenditureEncumbrances(payload)
