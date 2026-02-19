%dw 2.0
/*
* INT 366-1 Temp - Mapping file activity
* 20250722 - Aurelia Cadar + Mapping the payload to json output
*/
output application/json
---
items: (payload map ((entity, indOf) -> 
    entity ++ {
        status: 'F'
    }
))
