%dw 2.0
output application/json
---
{"typeobject": p('objecstoretypes.ems2.lastRuntime'),
 "uniquekey": p('objecstoretypes.ems2.uniquekey'),
 "objectproperties": {
    lastRunTime : vars.lastRunTime
 }
}