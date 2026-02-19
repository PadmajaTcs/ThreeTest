%dw 2.0
/*
 * 20250306 - Aurelia Cadar - updated field names after source change
 */
output application/json
---
{
  "id": vars.unitNameId,
  "category": "Contact",
  "name": "Unit Name",
  "code": "Unit Name",
  "required": true,
  "type": "Choice - Single Answer",
  "details": {
    "displayType": "Dropdown",
    "choices": (vars.workdayData filter $.orgSubType != "Top Level" and $.orgSubType != "Major Office" and $.orgSubType != "Branch") map {
   "text": $.orgName
 } distinctBy (value) -> { "unique" : value }
  }
}