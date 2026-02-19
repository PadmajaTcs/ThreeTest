%dw 2.0
output application/json
---
(payload.Envelope.Body.Get_Integration_Events_Response.Response_Data.Integration_Event.Background_Process_Instance_Data.*Output_Document_Data.Integration_Repository_Document_Data.Document_Tag_Reference).*ID[1]