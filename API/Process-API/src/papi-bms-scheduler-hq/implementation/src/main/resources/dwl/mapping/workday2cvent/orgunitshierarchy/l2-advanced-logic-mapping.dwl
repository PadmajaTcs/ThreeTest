%dw 2.0
/*
 * 20250306 - Aurelia Cadar - updated field names after source change
 */
import * from dw::core::Strings
output application/json
fun mapOrgCodeToCompanyName(orgCode) = substring(orgCode,0,2) match {
	        case "RC" -> "IARC"
	        case "AI" -> "UNAIDS"
	        case "CC" -> "ICC"
	        case "UT" -> "UNITAID"
	        else -> "WHO"
    	}
var filteredData = vars.workdayData filter ($.orgSubType != "Top Level") and ($.budgetCenterFlag == false) and (!isEmpty($.region))
fun filterOrgByCompany(data, companyFilter) = data filter mapOrgCodeToCompanyName($.code) == substringBefore(companyFilter, " -")
fun mapRegionToId(regions, region) = (regions.details.choices filter $.text == region)[0].id
---
{
    "sourceCustomFieldId": vars.entityId,
    "defaultChoices": [],
    "sourceChoices": vars.entities.details.choices map {
        "sourceCustomFieldChoice": $.id,
        "choices": (filterOrgByCompany(filteredData, $.text) map (item) -> mapRegionToId(vars.regions,item.region)) distinctBy (value) -> { "unique" : value }
    }
}