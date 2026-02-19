%dw 2.0
/*
 * 20250925 - Aurelia Cadar - changed typeobject to lastrun
 */
output application/json
---
{
    "typeobject": p('objecstoretypes.traveltieback.flow1.getTime.lastrun'),
    "uniquekey": vars.osEntry.uniquekey,
    "objectproperties":
    {
        "inetgrationid": vars.osEntry.objectproperties.inetgrationid,
        "lastdatetimerun": now() as DateTime
    }
}