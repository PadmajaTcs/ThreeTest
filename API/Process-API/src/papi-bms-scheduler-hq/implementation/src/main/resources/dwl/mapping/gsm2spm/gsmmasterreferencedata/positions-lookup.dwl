%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceLookups

---

payload map ((item) -> 
    item update {
        case .SPM_TeamUnit1__c			-> translateAccountByName($ replace "\\" with "", vars.lookupAccountByName)
        case .SPM_Role__c				-> translateRoleByName($, vars.lookupRoleByName)
        case .SPM_DutyStation__c		-> translateDutyStationByName($, vars.lookupDutyStationByName)
        case .SPM_Manager1__c			-> translateManager($, vars.lookupManagerByExternalId)
        case .SPM_OwningProjectId__c	-> translateOwningProject($, vars.lookupOwningProjectByExternalId)
    }
)