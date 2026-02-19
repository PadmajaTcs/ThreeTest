%dw 2.0
/*
 * 20250617 - Aurelia Cadar - created L3 Cost center mapping file
 * 20250715 - Aurelia Cadar - changed category to use variable
 */
output application/json
---
{
  "id": vars.costCenterId,
  "category": vars.category,
  "name": "Cost Center",
  "code": "Cost Center",
  "required": true,
  "type": "Choice - Single Answer",
  "details": {
    "displayType": "Dropdown",
    "choices": (vars.gsmData filter (item) -> item.orgLevelTrl == "3") map {
   "text": $.orgCode ++ " - " ++ $.orgName
 }
  }
}