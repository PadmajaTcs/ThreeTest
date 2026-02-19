%dw 2.0
/*
* INT 365-1 Temp - Mapping file
* 20250715 - Aurelia Cadar + Mapping the payload to json output
* 20251212 - Aurelia Cadar - Removed azure error records
*/
output application/json
---
items: (payload map ((entity, indOf) -> 
    entity ++ {
        status: 'F'
    }
)) default []