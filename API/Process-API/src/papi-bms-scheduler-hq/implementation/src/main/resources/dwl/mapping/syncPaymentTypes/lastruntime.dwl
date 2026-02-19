%dw 2.0
output application/json
---
{
    "typeobject": p('syncPaymentTypes.postTime.typeobject'),
    "uniquekey":  p('syncPaymentTypes.postTime.uniquekey'),
    "objectproperties":
    {
        "integrationid":  p('syncPaymentTypes.postTime.integrationid'),
        "lastdatetimerun": vars.WD_execution_time

    }
}