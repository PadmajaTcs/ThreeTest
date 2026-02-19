%dw 2.0
output application/json
---
{
    "typeobject": p('objecstoretypes.traveltieback.flow2.postTime.typeobject'),
    "uniquekey": p('objecstoretypes.traveltieback.flow2.postTime.uniquekey'),
    "objectproperties":
    {
        "inetgrationid": p('objecstoretypes.traveltieback.flow2.postTime.uniquekey'),
        "cventjobid": payload.id
    }
}