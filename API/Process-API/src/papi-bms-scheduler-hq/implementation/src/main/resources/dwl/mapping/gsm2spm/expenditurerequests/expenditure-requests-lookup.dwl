%dw 2.0
output application/java
import * from dwl::commons::gsm2spm::SalesforceLookups
---
payload map (entry, index) -> entry update {
	case .SPM_Project__c             -> translateLookup(entry."SPM_Project__c"                       ,vars.lookupProject)
	case .ampi__Activity__c          -> translateLookup(entry."ampi__Activity__c"                    ,vars.lookupActivity)
	case .SPM_OrgUnit__c             -> translateAccount(entry."SPM_OrgUnit__c"                      ,vars.lookupAccount)
	case .SPM_ExpenditurePlan__c!    -> translateExpPlanByExpPlanId(entry."SPM_ExpenditurePlanID__c" ,vars.lookupExpPlanByExpPlanId)
	//Required
	case .ampi__Budget__c            ->	translateLookup(entry."SPM_Project__c"                       ,vars.lookupBudget)
	case .ampi__Reporting_Period__c  -> translateLookup(entry."SPM_Project__c"                       ,vars.lookupReportingPeriod)
}