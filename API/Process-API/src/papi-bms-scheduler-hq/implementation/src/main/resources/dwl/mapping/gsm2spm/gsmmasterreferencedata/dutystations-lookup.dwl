%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceLookups

---

payload map ((item) -> 
    item update {
        case .ampi__Parent_Geographical_Area__c -> translateCountry($, vars.lookupCountry)
    }
)