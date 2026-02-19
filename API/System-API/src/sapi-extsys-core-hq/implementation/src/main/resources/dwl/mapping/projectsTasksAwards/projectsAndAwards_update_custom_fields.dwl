%dw 2.0
/*
 * 20250723 - satyam pisal - replaced tasks-awards mapping file with projects-awards mapping file
 */
output application/json
var projectIdCustomField = Mule::p('cvent.properties.customFieldIds.projectIds')
---
{
    "sourceCustomFieldId": projectIdCustomField,
    "sourceChoices": payload map {
        "sourceCustomFieldChoice": $.projectid,
        "choices": read($.awardid, "application/json")
    }
}