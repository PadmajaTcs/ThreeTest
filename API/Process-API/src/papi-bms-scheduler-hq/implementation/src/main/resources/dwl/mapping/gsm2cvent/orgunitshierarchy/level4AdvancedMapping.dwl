%dw 2.0
import first from dw::core::Strings
/*
 * 20250617 - Aurelia Cadar - created L4 advanced Cost center Unit name mapping file
 */
output application/json
fun findCostCenterId(costCenter) = (vars.costCenters.details.choices filter ($.text first 6) == costCenter as String)[0].id
fun findUnitNameId(unitName) = (payload.details.choices filter $.text == unitName)[0].id
---
{
    "sourceCustomFieldId": vars.costCenterId,
    "defaultChoices": [],
    "sourceChoices": ((vars.gsmData filter (item) -> item.orgLevelTrl == "4") groupBy ((item, index) -> item.parentOrgCode) mapObject ((value, key, index) -> {
    "sources": {
    	"sourceCustomFieldChoice": findCostCenterId(key),
        "choices": value map ((item, index) -> findUnitNameId(item.orgCode ++ " - " ++ item.orgName))
    }    
    })).*sources filter $.sourceCustomFieldChoice != null
}