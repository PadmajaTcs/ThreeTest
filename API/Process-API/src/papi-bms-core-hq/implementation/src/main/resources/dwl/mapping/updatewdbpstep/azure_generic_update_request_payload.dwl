%dw 2.0
output application/json
/*
* 2025-07-07 ankush goel added for grouping of transactions to send to azure generic update
* 2025-07-09 ankush goel updated mapping
* 2025-07-10 - jagath vasarla - updated object keys
*/
var v1 = (flatten(payload.payload)) map $ groupBy ($.gsmStatus ++ $.bpUpdateStatus) 
---
{
    "bpSuccess" : v1."11" map {"batchId" :$.batchId},
    "bpFailure" : v1."10" map {"batchId" :$.batchId},
    "success" : v1."01" map {"batchId" :$.batchId},
    "failure" : v1."00" map {"batchId" :$.batchId},
}