%dw 2.0
output application/json
---
{
    "typeobject": p('objecstoretypes.gradedEmergencies.postTime.typeobject'),
    "uniquekey":  p('objecstoretypes.gradedEmergencies.postTime.uniquekey'),
    "objectproperties":
    {
        "integrationid":  p('objecstoretypes.gradedEmergencies.postTime.integrationid'),
        "lastdatetimerun": vars.execution_time

    }
}