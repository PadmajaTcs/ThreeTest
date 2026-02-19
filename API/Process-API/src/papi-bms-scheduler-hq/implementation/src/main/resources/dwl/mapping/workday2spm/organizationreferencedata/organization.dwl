%dw 2.0
/*
 * INT365 - mapping file
 * 20250127 Aurelia - Fixed mapping
 */
import * from dw::util::Coercions
import * from dw::core::Strings
output application/java
ns wd urn:com.workday.report/CR_INT127_Generic_Organization_Outbound
---
{
        Name: payload.orgName,
        CEM_Abbreviation__c: payload.shortCode,
        CEM_BudgetCenter__c: payload.budgetCenterFlag,
        CEM_DateFrom__c: payload.dateFrom as Date default null,
        CEM_DateTo__c: payload.dateTo as Date default null,
        Parent: {
        	External_ID__c: if (!isEmpty(payload.orgIdParent)) ("CEM_INT_" ++ payload.orgIdParent) else null
        },
        CEM_Status__c: if (payload.isActive) "Active" else "Inactive",
        Type: payload.orgSubType,
        External_ID__c: if (!isEmpty(payload.organizationId)) ("CEM_INT_" ++ payload.organizationId) else null,
        CEM_LastEffectiveDate__c: null,
        CEM_OrgPath__c: payload.orgPath,
        CEM_WhoRegionalOffice__c: null,
        SPM_GeographicArea__r: {
        	SPM_ExternalID__c: substring(payload.locationId,7,10)
        },
        RecordTypeId: vars.recordTypeId,
        SPM_Location__c: payload.locationId,
        SPM_AvailableInSPM__c: true,
        AvailableInCEM__c: true,
        SPM_CostCenter_External_ID__c: payload.costCenterID,
        OwningEntity__c: payload.companyName
}
