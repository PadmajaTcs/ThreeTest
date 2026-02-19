%dw 2.0
output application/json
/*
 * 20240603 - jerome carton - remove the records where shortcode is defined to empty value
 * 20240612 - Abhilash - in order to make sure shortcode is not empty
*/
---
(((payload map
{
    ("level1":{
        "WID": $.WID1,
        "shortCode": $.cost_center_reference_id,
        "value": $.cost_center_name
    }) if $.cost_center_reference_id != "" and $.cost_center_name != "",
    ("level2": {
        "WID": $.WID2,
        "shortCode": $.project_id,
        "value": $.project_name,
        "inactive_current": $.inactive_current
    }) if $.cost_center_reference_id != "" and  $.project_id != "" and $.project_id != ""
}) filter ($.level1.WID != null)) distinctBy $.level1.shortCode) distinctBy $.level2.shortCode
