%dw 2.0
/*
* INT 126c Temp - Azure mapping file
* 20250703 - Aurelia Cadar + Mapping the payload to json output
* 20250715 - Aurelia Cadar - Fixed mapping
*/
output application/json
---
items: ((vars.failedAzureData map ((entity, indOf) -> 
    entity ++ {
        status: 'F'
    }
)) default []) ++ (vars.successAzureData default [])