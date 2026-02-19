%dw 2.0
/*
 * 20250624 - satyam pisal -  initial code
 */
output application/json
var taskIdCustomField = Mule::p('cvent.properties.customFieldIds.taskIds')
---
{
    "id": taskIdCustomField,
    "category": "Budget Item",
    "name": "Task",
    "code": "Task",
    "required": true,
    "type": "Choice - Single Answer",
    "details": {
        "choices": payload.tasknumber map {
        	"text": $
        }
    },
    "displayType": "Dropdown"
}