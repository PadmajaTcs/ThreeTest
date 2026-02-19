%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceLookups

---

payload map ((item) -> 
    item update {
        case .SPM_GeographicArea__c -> translateDutyStationByName($, vars.lookupDutyStationByName)
    }
)