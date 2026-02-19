%dw 2.0
/*
* INT 341 - Mapping file Cities
* 20240426 - Marius Paraschiv + Mapping the payload
* 20240729 - Marius Paraschiv + Add annotation and update output
* 20240731 - Marius Paraschiv + Update filter mapping
* 20250723 - Marius Paraschiv + Update the input of mapping request
* 20250724 - Marius Paraschiv + Update the mapping and keep as initially
*/
@StreamCapable()
input payload application/json
output application/json deferred=true
import p from Mule

fun citiesReferenceObj(childrenContent) = ( do {
    childrenContent filter  ($.active == true) map (entity, indexOf) -> {
        sourceId: entity.cityId,
        typeObject: p('countriescities.typeObject'),
        data: {
            listId: p('countriescities.listId'),
            shortCode: entity.cityId,
            value: entity.cityName,
            parentCode: entity.countryCode
    }}
})
---
citiesReferenceObj(payload.data)
