%dw 2.0
import substringAfter from dw::core::Strings
output application/json
/*
* Transform the Aggregated Response
* 2024-03-04 + Srinu Kayakokula + Mapping the payload to Final Output
*/
var data =Mule::p('workday.budgetCheck.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
---
{
 records: sizeOf(payload.transactionLines) default 0,
 tenant: (result default[])[0],
 duration: ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
 overallStatus: payload.overallStatus.descriptor,
    budgetdate: payload.inflightTransactionDate,
    company: payload.company.descriptor,
    lines: payload.transactionLines map {
        aggregatedTransactionAmount: $.planInformation[0].aggregatedTransactionAmount,
        planAmount: $.planInformation[0].planAmount,
        spendAmount: $.planInformation[0].spendAmount,
        availableAmount: $.planInformation[0].availableAmount,
        lineStatus: $.planInformation[0].lineStatus.descriptor,
        project: ($.planInformation[0].accountingWorktagsOrAggregationDimension.descriptor filter ($ contains "Project") joinBy "") substringAfter ": ",
        toptask: ($.planInformation[0].accountingWorktagsOrAggregationDimension.descriptor filter ($ contains "Top Task") joinBy "") substringAfter ": ",
        grant: ($.planInformation[0].accountingWorktagsOrAggregationDimension.descriptor filter ($ contains "Grant") joinBy "") substringAfter ": "
    }
}