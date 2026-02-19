%dw 2.0
/*
 * 20250617 - Aurelia Cadar - created L3 advanced Region Cost center mapping file
 * 20250715 - Aurelia Cadar - added separate region translation function for Event category
 */
output application/json
fun findRegionId(code) = code match {
	case "AF" -> (payload.data[0].details.choices filter ($.text == "AFRO"))[0].id
	case "EM" -> (payload.data[0].details.choices filter ($.text == "EMRO"))[0].id
	case "WP" -> (payload.data[0].details.choices filter ($.text == "WPRO"))[0].id
	case "EU" -> (payload.data[0].details.choices filter ($.text == "EURO"))[0].id
	case "HQ" -> (payload.data[0].details.choices filter ($.text == "Headquarters"))[0].id
	case "SE" -> (payload.data[0].details.choices filter ($.text == "SEARO"))[0].id
	case "AI" -> (payload.data[0].details.choices filter ($.text == "UNAIDS Joint United Nations Programme on HIV/AIDS"))[0].id
	case "CC" -> (payload.data[0].details.choices filter ($.text == "ICC International Computing Centre"))[0].id
	case "UT" -> (payload.data[0].details.choices filter ($.text == "UNITAID"))[0].id
	case "AM" -> (payload.data[0].details.choices filter ($.text == "AMRO"))[0].id
	else -> null
}
fun findRegionIdEvents(code) = code match {
	case "AF" -> (payload.data[0].details.choices filter ($.text == "AF Africa"))[0].id
	case "EM" -> (payload.data[0].details.choices filter ($.text == "EM Eastern Mediterranean"))[0].id
	case "WP" -> (payload.data[0].details.choices filter ($.text == "WP Western Pacific"))[0].id
	case "EU" -> (payload.data[0].details.choices filter ($.text == "EU Europe"))[0].id
	case "HQ" -> (payload.data[0].details.choices filter ($.text == "HQ Headquarters"))[0].id
	case "SE" -> (payload.data[0].details.choices filter ($.text == "SE South East Asia"))[0].id
	case "AI" -> (payload.data[0].details.choices filter ($.text == "AID UNAIDS Joint United Nations Programme on HIV/AIDS"))[0].id
	case "CC" -> (payload.data[0].details.choices filter ($.text == "ICC ICC International Computing Centre"))[0].id
	case "UT" -> (payload.data[0].details.choices filter ($.text == "UTD UNITAID"))[0].id
	case "AM" -> (payload.data[0].details.choices filter ($.text == "AM AMRO"))[0].id
	else -> null
}
fun findCostCenterId(costCenter) = (vars.costCenters.details.choices filter $.text == costCenter)[0].id
---
{
    "sourceCustomFieldId": vars.regionId,
    "defaultChoices": [],
    "sourceChoices": ((vars.gsmData filter (item) -> item.orgLevelTrl == "3") groupBy ((item, index) -> item.parentOrgCode) mapObject ((value, key, index) -> {
    "sources":
    	{
        "sourceCustomFieldChoice": if(vars.category == "Contact") findRegionId(key) else findRegionIdEvents(key),
        "choices": value map ((item, index) -> findCostCenterId(item.orgCode ++ " - " ++ item.orgName))
    	}
    })).*sources filter $.sourceCustomFieldChoice != null
}