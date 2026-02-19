%dw 2.0
/*
 * 20250306 - Aurelia Cadar - updated field names after source change
 */
output application/json
---
{
  "id": vars.regionId,
  "category": "Contact",
  "name": "Region",
  "code": "Region",
  "required": true,
  "type": "Choice - Single Answer",
  "details": {
    "displayType": "Dropdown",
    "choices": (vars.workdayData filter ($.orgSubType != "Top Level" and !isEmpty($.region))) map {
   "text": $.region
 } distinctBy (value) -> { "unique" : value }
  }
}