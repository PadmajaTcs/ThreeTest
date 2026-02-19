%dw 2.0
/*
 * 20250306 - Aurelia Cadar - updated field names after source change
 */
output application/json
var filteredData = vars.workdayData filter $.orgSubType != "Top Level" and $.orgSubType != "Major Office" and $.orgSubType != "Branch"
fun filterOrgByCostCenter (data, ccFilter) = data filter $.costCenterCode == ccFilter
fun mapUnitNameToId(unitNames, unitName) = (unitNames.details.choices filter $.text == unitName)[0].id
---
{
    "sourceCustomFieldId": vars.costCenterId,
    "defaultChoices": [],
    "sourceChoices": vars.costCenters.details.choices map {
        "sourceCustomFieldChoice": $.id,
        "choices": (filterOrgByCostCenter(filteredData, $.text) map (item) -> mapUnitNameToId(payload, item.orgName)) distinctBy (value) -> { "unique" : value }
    }
}