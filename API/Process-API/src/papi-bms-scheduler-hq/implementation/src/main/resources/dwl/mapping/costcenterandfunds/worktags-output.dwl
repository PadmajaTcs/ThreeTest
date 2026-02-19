%dw 2.0
output application/json
---
payload.Envelope.Body.Get_Related_Worktags_for_Worktags_Response.Response_Data.*Related_Worktags.*Related_Worktags_Data map{
    "WID": $.Related_Worktag_Reference.*ID filter($.@'type' == "WID") joinBy "",
    "Organization_Reference_ID": $.Related_Worktag_Reference.*ID filter($.@'type' == "Organization_Reference_ID") joinBy "",
    "Custom_Organization_Reference_ID": $.Related_Worktag_Reference.*ID filter($.@'type' == "Custom_Organization_Reference_ID") joinBy "",
    "WID4": $.Related_Worktags_by_Type_Data.Allowed_Worktag_Data.Allowed_Worktag_Reference.*ID filter($.@'type' == "WID")joinBy "",
    "grant_id": $.*Related_Worktags_by_Type_Data.Allowed_Worktag_Data.Allowed_Worktag_Reference.*ID filter($.@'type' == "Grant_ID")joinBy ""
}