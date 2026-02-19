%dw 2.0
/*
 * 20250624 - satyam pisal -  initial code
 */
output application/json
var awardIdCustomField = Mule::p('cvent.properties.customFieldIds.awardIds')
---
{
    "id": awardIdCustomField,
    "category": "Budget Item",
    "name": "Grant",
    "code": "Award",
    "required": true,
    "type": "Choice - Single Answer",
    "details": {
        "choices": payload.awardnumber map {
        	"text": $
        }
    },
    "displayType": "Dropdown"
}