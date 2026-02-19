%dw 2.0
output application/json
---
payload.Envelope.Body.Get_Organizations_Response.Response_Data.*Organization.Organization_Data map{
    "Reference_ID": $.Reference_ID,
    "Name": $.Name,
    "Organization_Code": $.Organization_Code,
    "WDID": $.Organization_Type_Reference.ID
}