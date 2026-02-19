%dw 2.0
output application/json
/*
* Transform the SAP Concur JSON Upsert Output
* 2024-06-18 + Srinu Kayakokula + Mapping the SAP Concur JSON Upsert Output
* 20241113 - Aurelia Cadar - Removed level 2
* 20250314 - Aurelia Cadar - Changed shortCode to use organizationByID
* 20250317 - Aurelia Cadar - Changed sourceId to use organizationByID
*/
---
{
   sourceId: payload.organizationByID default "",
   typeObject: Mule::p('travelList.typeObject'),
   data: {
     listId: Mule::p('travelList.listId'),
     shortCode: payload.organizationByID,
     value: payload.organizationByName
   }
}