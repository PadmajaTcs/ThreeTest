%dw 2.0
output application/json
---
{"typeobject": vars.eventHeaders.'original_client_id',
 "uniquekey": p('objecstoretypes.workerDataJobId.uniquekey'),
 "objectproperties": {
    "applicationId": vars.eventHeaders.'original_client_id',
    "status": vars.status,
    "jobCreated": payload.Envelope.Body.Launch_Integration_Event_Response.Integration_Event.Integration_Event_Data.Initiated_DateTime,
    "lastUpdated": now(),
    "jobId":(payload.Envelope.Body.Launch_Integration_Event_Response.Integration_Event.Integration_Event_Reference)[0],
    "lastName": vars.eventQueryParams.lastName default "",
    "emailAddress": vars.eventQueryParams.emailAddress default ""

 }
}