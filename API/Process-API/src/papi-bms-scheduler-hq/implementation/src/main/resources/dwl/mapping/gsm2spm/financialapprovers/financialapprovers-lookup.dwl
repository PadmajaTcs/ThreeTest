%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceLookups

---

payload map ((item) -> 
    item update {
        case .npe5__Contact__c 		-> translateContact($, vars.lookupContact)
        case .npe5__Organization__c -> translateAccountByName($, vars.lookupAccountByName)
    }
)