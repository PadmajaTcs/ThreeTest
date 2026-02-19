%dw 2.0
output application/json
/*
 * 20250621 - soumallya dutta - input params for insert Azure db 
 * 20250703 - soumallya dutta - modified date format
 * 20250711 - soumallya dutta - modified date timeZone
 */
 var creationDateTime = (now() >> "CET") as String { format: "yyyy-MM-dd HH:mm:ss" }
---
[{
 	"integrationID": vars.eventQueryParams.intId,
    "batchID": vars.batchId,
    "eventWID": vars.eventWId,
    "gsmStatus": "0",
    "wdStatus": "0",
    "processFlag": "0",
    "manualEntry": "0",
    "creationDatetime": creationDateTime,
    "lastUpdateTime": creationDateTime
}]