%dw 2.0
/*
 * 20250401 - Aurelia Cadar - removed iscurrent condition and added it as output  
 */
output application/json
var query = "{occurrencehistorys(occurrencetype:2,filter:{modifieddate_gt:\"dates\"}){id,occurrencename,modifieddate,latestgradetext,latesthazardname,latestgradeweight,iscurrent}}"
---
{
    "query": (query splitBy "dates")[0] as String ++ vars.lastruntime ++ (query splitBy "dates")[1] as String,
    "variables": null,
    "operationName": null
}