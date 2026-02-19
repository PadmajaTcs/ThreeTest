%dw 2.0
output application/json
/*
* Transform the SAP Concur JSON Delete Output
* 2024-06-18 + Srinu Kayakokula + Mapping the SAP Concur JSON Delete Output
*/
---
{
   sourceId: (payload.ID) ++ "_" ++ payload.code default "",
   typeObject: Mule::p('travelList.typeObject')
}