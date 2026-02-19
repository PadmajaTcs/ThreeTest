%dw 2.0
/*
 * 20250306 - Aurelia Cadar - updated field names after source change
 */
output application/json
---
{
  "id": vars.costCenterId,
  "category": "Contact",
  "name": "Cost Center",
  "code": "Cost Center",
  "required": true,
  "type": "Choice - Single Answer",
  "details": {
    "displayType": "Dropdown",
    "choices": (vars.workdayData filter (item) -> item.budgetCenterFlag == true) map {
   "text": $.costCenterCode
 } distinctBy (value) -> { "unique" : value }
  }
}