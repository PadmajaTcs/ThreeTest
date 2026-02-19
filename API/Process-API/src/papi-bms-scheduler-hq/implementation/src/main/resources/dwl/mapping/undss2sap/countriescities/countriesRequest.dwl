%dw 2.0
/*
* INT 341 - Mapping file Countries
* 20240426 - Marius Paraschiv + Mapping the payload
* 20240729 - Marius Paraschiv + Add annotation and update output
* 20240731 - Marius Paraschiv + Add filter mapping
* 20250723 - Marius Paraschiv + Update the input of mapping request
*/
output application/json
---
(payload.data filter ($.active == true) map (( entity, index) -> {
	sourceId: entity.countryCode,
    typeObject: p('countriescities.typeObject'),
    data: {
       listId: p('countriescities.listId'),
       shortCode: entity.countryCode,
       value: entity.shortName  
    }
})) default []
