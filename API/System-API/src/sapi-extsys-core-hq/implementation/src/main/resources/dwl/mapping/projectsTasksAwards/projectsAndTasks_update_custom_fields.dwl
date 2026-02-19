%dw 2.0
/*
 * 20250624 - satyam pisal -  initial code
 * 20250716 - satyam pisal - updated mapping to process taskIds as array
 */
output application/json
var projectIdCustomField = Mule::p('cvent.properties.customFieldIds.projectIds')
---
{
    "sourceCustomFieldId": projectIdCustomField,
    "sourceChoices": payload map {
        "sourceCustomFieldChoice": $.projectid,
        "choices": read($.taskid, "application/json")
    }
}