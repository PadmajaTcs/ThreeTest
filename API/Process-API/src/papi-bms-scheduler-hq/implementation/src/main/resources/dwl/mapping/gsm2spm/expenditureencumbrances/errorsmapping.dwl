%dw 2.0
/*
* INT 27AA - Mapping file Sync expenditure encumbrances
* 20250617 - Marius Paraschiv + Mapping the payload to json output
*/
output application/json
---
items: payload map ((entity, indOf) -> 
    entity ++ {
        status: 'F'
    }
)