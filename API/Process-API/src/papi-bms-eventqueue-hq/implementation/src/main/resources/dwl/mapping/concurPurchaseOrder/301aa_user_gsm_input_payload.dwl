%dw 2.0
output application/json
/*
 * 20250625 - Thanees Ahmed -  initial draft for INT-301AA
 */
var paymentCurrencyEft1 = vars.spendUserDetails."urn:ietf:params:scim:schemas:extension:spend:2.0:User".customData filter ($.id contains "custom6")
var paymentCurrencyEft2 = vars.spendUserDetails."urn:ietf:params:scim:schemas:extension:spend:2.0:User".customData filter ($.id contains "custom7")
---
[
    {
        "travelRequestId" : vars.travelRequestId,
        "paymentCurrencyEft1" : paymentCurrencyEft1[0].value,
        "paymentCurrencyEft2" : paymentCurrencyEft2[0].value,
        "travellerId" : vars.employeeNumber,
        "supervisorId" : vars.supervisorEmployeeNumber,
        "createdOn": (now() >> "CET") as String {format: "dd-MMM-yyyy HH:mm:ss"}
    }
]