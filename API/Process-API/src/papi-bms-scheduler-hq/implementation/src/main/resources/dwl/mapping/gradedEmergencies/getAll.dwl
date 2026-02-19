%dw 2.0
/*
 * 20250401 - Aurelia Cadar - removed iscurrent condition and added it as output  
 */
output application/json
---
{
    "query": "{occurrencehistorys(occurrencetype:2){id,occurrencename,modifieddate,latestgradetext,latesthazardname,latestgradeweight,iscurrent}}",
    "variables": null,
    "operationName": null
}