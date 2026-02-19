%dw 2.0
output application/json
/*
 * 20250625 - Thanees Ahmed -  initial draft for INT-301AA
 * 20250721 - Thanees Ahmed -  Added cash advance id attribute
 * 20250722 - Thanees Ahmed -  Updated mapping for payment method attribute
 */
---
[
    {
        "travelRequestId" : vars.travelRequestId,
        "emergencyTravel" : if(vars.policyId == p('301aa.properties.emergencyTravelPolicyId')) "Y" else "N",
        "travelRequestNumber" : vars.travelRequestDetails.requestId,
        "travelType" : vars.travelRequestDetails.custom8.code,
        "paymentMethod" : vars.paymentMethod,
        "travelStartDate" : vars.travelRequestDetails.custom17.value as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
        "travelEndDate" : vars.travelRequestDetails.custom18.value as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
        "lumpSumOption" : "N",
        "travelAgentVendor" : vars.travelAgencyDetails,
        "capacity" : vars.travelRequestDetails.custom16.code,
        "travelPurpose" : vars.travelPurposeDetails,
        "remarks" : vars.travelRequestDetails.name,
        "expenseType" : vars.expenditureType,
        "cashAdvance" : vars.cashAdvanceDetails default null,
        "cashAdvanceCurrency" : vars.travelRequestDetails.totalApprovedAmount.currency,
        "cashAdvanceId" : vars.cashAdvanceId default null,
        "createdOn": (now() >> "CET") as String {format: "dd-MMM-yyyy HH:mm:ss"}
    }
]