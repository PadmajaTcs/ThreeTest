%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceLookups

---
payload map ((item) -> 
    item update {
        case .RecordTypeId! 			-> translateRecordType(item.SPM_Type__c, vars.lookupRecordType)
        case .SPM_RequestingUnit__c 	-> translateAccountByName($, vars.lookupAccountByName)
        case .SPM_BudgetCentre__c 		-> translateAccountByName($, vars.lookupAccountByName)
        case .SPM_LastRevisedBy__c 		-> translateContact($, vars.lookupContact)
        case .SPM_ResponsibleOfficer__c -> translateContact($, vars.lookupContact)
    }
)