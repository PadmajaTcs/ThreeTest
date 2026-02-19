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
fun filterOrgByRegion(data, regionFilter) = data filter $.region == regionFilter
fun mapCCToId(ccList, cc) = (ccList.details.choices filter $.text == cc)[0].id
---
{
    "sourceCustomFieldId": vars.regionId,
    "defaultChoices": [],
    "sourceChoices": vars.regions.details.choices map {
        "sourceCustomFieldChoice": $.id,
        "choices": if($.text == "UNITAID") ((vars.workdayData filter (item) ->(item.region == $.text and mapOrgCodeToCompanyName(item.code) == "UNITAID" and item.budgetCenterFlag == true)) map (cc) -> mapCCToId(vars.costCenters, cc.costCenterCode)) distinctBy (value) -> { "unique" : value }
        else ((vars.workdayData filter (item) -> (item.region == $.text and mapOrgCodeToCompanyName(item.code) != "UNITAID" and item.budgetCenterFlag == true))  map (cc) -> mapCCToId(vars.costCenters, cc.costCenterCode)) distinctBy (value) -> { "unique" : value }
    }
}