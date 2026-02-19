%dw 2.0
/*
 * 20250617 - Aurelia Cadar - created L4 Unit Name mapping file 
 * 20250715 - Aurelia Cadar - changed category to use variable
 */
output application/json
---
{
  "id": vars.unitNameId,
  "category": vars.category,
  "name": "Unit Name",
  "code": "Unit Name",
  "required": true,
  "type": "Choice - Single Answer",
  "details": {
    "displayType": "Dropdown",
    "choices": ((vars.gsmData filter (item) -> item.orgLevelTrl == "4") map {
	   "text": $.orgCode ++ " - " ++ $.orgName
	 }) distinctBy ((elem) -> elem.text)
  }
}