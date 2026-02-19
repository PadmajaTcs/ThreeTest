%dw 2.0
/*
* INT 366-1 Temp - Mapping file positions
* 20250722 - Aurelia Cadar + Mapping the payload to json output
* 20251210 - Aurelia Cadar - Removed Azure error records
*/
output application/json
---
items: (payload map ((entity, indOf) -> 
    entity ++ {
        status: 'F'
    }
)) default []