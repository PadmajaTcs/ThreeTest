%dw 2.0
/*
* INT 469 - Mapping file travel request expenses
* 20250407 - Marius Paraschiv + Mapping the payload for request expenses
*/
output application/json
fun travelExpensesStruct(expense, dateTime) = ( do {
    fun times(time: Any, param: Boolean, ref: Boolean) = if(!isBlank(time)) {
        start: param, date: time
    } else {
        start: param, date: now() as Date
    } 
    var travel = expense.data.payload
    ---
    if (expense != null) {
        allocations: [],
        expenseType: {
            id: 'AIRFR',
            name: 'Airfare paid by WHO'
        },
        businessPurpose: travel.SPM_AdditionalInformation__c,
        transactionAmount: {
            currency: travel.SPM_CurrencyCode__c,
            value: travel.SPM_EstimatedTicketCost__c
        },
        transactionDate: dateTime,
        tripData: {
            agencyBooked: true,
            selfBooked: false,
            tripType: 'ROUND_TRIP',
            legs: [{
                    returnLeg: times(travel.SPM_StartDate__c, false, true).start,
                    startDate: times(travel.SPM_StartDate__c, false, true).date
                },
                {
                    returnLeg: times(travel.SPM_EndDate__c, true, false).start,
                    startDate: times(travel.SPM_EndDate__c, true, false).date
            }],
            segmentType: {
                category: 'REQ_SEG_AIRFR',
                code: 'AIRFR',
                name: 'Air Ticket paid by WHO'
    }}}
    else 
        null
    })
---
travelExpensesStruct(payload, now() as String {format: "yyyy-MM-dd'T'HH:mm:ss"})