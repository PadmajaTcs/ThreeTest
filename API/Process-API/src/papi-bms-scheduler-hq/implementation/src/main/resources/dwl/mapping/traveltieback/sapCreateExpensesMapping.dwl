%dw 2.0
/*
 * 20250729 - Aurelia Cadar - Create Sap Expenses request mapping
 * 20251218 - Aurelia Cadar - Removed business purpose field
 */
output application/json
---
{
    "allocations": [],
    "expenseType": {
        "id": p("traveltieback.expenses.expenseTypeId"),
        "name": p("traveltieback.expenses.expenseTypeName")
    },
    "transactionAmount": {
        "currency": vars.initialPayload.budgetItemCurrencyCode,
        "value": vars.initialPayload.budgetItemTicketValue
    },
    "transactionDate": vars.initialPayload.budgetItemDate.timestamp as Date {format: "YYYY-MM-DD"} default null,
    "tripData": {
        "agencyBooked": true,
        "selfBooked": false,
        "tripType": p("traveltieback.expenses.tripType"),
        "legs": [
            {
                "returnLeg": false,
                "startDate": vars.initialPayload.eventStart.timestamp as Date {format: "YYYY-MM-DD"} default null
            },
            {
                "returnLeg": true,
                "startDate": vars.initialPayload.eventEnd.timestamp as Date {format: "YYYY-MM-DD"} default null
            }
        ],
        "segmentType": {
            "category": p("traveltieback.expenses.segmentTypeCategory"),
            "code": p("traveltieback.expenses.segmentTypeCode"),
            "name": p("traveltieback.expenses.segmentTypeName")
        }
    }
}