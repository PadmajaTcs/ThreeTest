%dw 2.0
output application/json
---
payload.Report_Data.*Report_Entry map (item) ->{
    "WID1": item.Worktags.ID,
    "cost_center_reference_id": item.Worktags.*ID filter ($.@'type' == "Cost_Center_Reference_ID") joinBy "",
    "cost_center_name": (item.Worktags.@Descriptor splitBy ":")[1],
    "WID2": item.Project_State.ID,
    "project_id": item.referenceID,
    "project_name": item.projectName,
    "inactive_current": item."Inactive_-_Current"
}