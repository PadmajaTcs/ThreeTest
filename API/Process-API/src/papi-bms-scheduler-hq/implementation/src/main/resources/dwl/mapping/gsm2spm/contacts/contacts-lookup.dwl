%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceLookups

---

payload map ((item) -> 
    item update {
        case .AccountId 			-> translateAccountByOrganizationId($, vars.lookupAccountByOrganizationId)
        case .SPM_DutyStation__c 	-> translateDutyStationByName($, vars.lookupDutyStationByName)
    }
)