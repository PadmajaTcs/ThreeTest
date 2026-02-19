%dw 2.0
output application/json
/*
* Transform the Workday Request
* 2024-03-04 + Srinu Kayakokula + Mapping the Workday Request
*/
---
{
    "transactionLines": payload.lines default [] map {
        transactionAmount: {
            value:  $.transactionAmount
        },
        accountingWorktags: [
            {
               id: "Project_ID=" ++ ($.project default "")
            },
            {
               id: "Grant_ID=" ++ ($.grant default "")
            },
            {
               id: "Custom_Organization_Reference_ID=" ++ ($.topTask default "")
            }
        ],
        currency: {
            id: "Currency_ID=" ++ ($.currency default "")
        }
    },
    inflightTransactionDate: payload.budgetdate,
    company: {
        id : "Company_Reference_ID=" ++ (payload.company default "")
    }
}