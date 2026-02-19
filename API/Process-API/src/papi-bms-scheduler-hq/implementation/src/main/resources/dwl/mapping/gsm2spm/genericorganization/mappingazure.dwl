%dw 2.0
/*
* INT 365-1 Temp - Azure mapping file
* 20250715 - Aurelia Cadar + Mapping the payload to json output
*/
output application/json
---
items: (vars.failedAzureData map ((entity, indOf) -> 
    entity ++ {
        status: 'F'
    }
)) ++ (vars.successAzureData default [])