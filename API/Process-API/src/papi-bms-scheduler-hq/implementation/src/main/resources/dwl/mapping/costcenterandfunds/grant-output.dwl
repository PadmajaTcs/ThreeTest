%dw 2.0
output application/json
---
payload.Envelope.Body.Get_Grants_Response.Response_Data.*Grant map{
    "WDID4": $.Grant_Reference.*ID filter($.@"type" == "WID")joinBy "",
    "grant_id": $.Grant_Reference.*ID filter($.@"type" == "Grant_ID")joinBy "",
    "grant_name": $.Grant_Data.Grant_Name,
    "grant_status": $.Grant_Data.Grant_is_Inactive
}