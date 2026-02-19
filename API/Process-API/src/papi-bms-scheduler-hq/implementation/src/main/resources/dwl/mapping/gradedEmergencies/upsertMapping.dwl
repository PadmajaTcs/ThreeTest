%dw 2.0
/*
 * 20250401 - Aurelia Cadar - changed mapping for single object instead of array
 */
output application/json
---
{
    "sourceId": payload.WID default "",
    "typeObject": p('syncgradedemergencies.typeObject'),
    "data":{
       "listId": p('syncgradedemergencies.listId'),
       "shortCode": payload.occurencename[0 to 8],
       "value": payload.occurencename
       
   }
}