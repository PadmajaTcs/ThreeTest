%dw 2.0
output application/json
---
{
    "typeobject": p('objecstoretypes.gradedEmergenciesToOne.postTime.typeobject'),
    "uniquekey":  p('objecstoretypes.gradedEmergenciesToOne.postTime.uniquekey'),
    "objectproperties":
    {
        "integrationid":  p('objecstoretypes.gradedEmergenciesToOne.postTime.integrationid'),
        "lastdatetimerun": vars.execution_time

    }
}   