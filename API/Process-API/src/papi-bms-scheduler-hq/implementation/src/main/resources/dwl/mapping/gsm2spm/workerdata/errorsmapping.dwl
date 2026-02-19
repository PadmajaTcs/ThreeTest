%dw 2.0
/*
* INT 126c Temp - Mapping file
* 20250701 - Aurelia Cadar + Mapping the payload to json output
* 20250716 - Aurelia Cadar - Added azure error records
* 20251205 - Aurelia Cadar - Removed azure error records
*/
output application/json
---
items: (payload map ((entity, indOf) -> 
    entity ++ {
        status: 'F'
    }
)) default []