%dw 2.0
/*
 * 20250624 - satyam pisal -  initial code
 */
output application/json
var projectIdCustomField = Mule::p('cvent.properties.customFieldIds.projectIds')
---
{
    "id": projectIdCustomField,
    "category": "Budget Item",
    "name": "Project",
    "code": "Project",
    "required": true,
    "type": "Choice - Single Answer",
    "details": {
        "choices": payload.projectnumber map {
        	"text": $
        }
    },
    "displayType": "Dropdown"
}