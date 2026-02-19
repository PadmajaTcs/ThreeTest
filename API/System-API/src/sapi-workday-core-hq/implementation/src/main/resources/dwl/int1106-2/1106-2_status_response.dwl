%dw 2.0
/*
 * 20250910 - Aurelia Cadar - Status response mapping file
 */
output application/json
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
output application/json
fun xmlDataCommon(xmlRefs, event) = (do {
    fun namesRefs(names, points) = names filter ((int, inx) -> int.@'type' == points) reduce $
    fun sevSystem(com) = {
        dateTime: com.Timestamp,
        severity: namesRefs(com.Severity_Level_Reference.*ID, 'Message_Severity_Level'),
        message: com.Message_Summary,
        lineNumber: com.Line_Number default "n/a"
    }
    fun docInteg(types) = {
        file: types.@File_Name,
        documentId: types.@Document_ID,
        'type': namesRefs(types.Content_Type_Reference.*ID, 'Content_Type_ID'),
        extension: namesRefs(types.Document_Type_Reference.*ID, 'Document_Type_ID')
    }
    ---
    if (xmlRefs != null) event match {
        case 'severity' -> xmlRefs map (xml, onx) -> sevSystem(xml)
        case 'document' -> xmlRefs.Repository_Document_Data map (tag, trs) -> docInteg(tag)
        else -> []
    } else null
})
---
{
	"status": payload.Envelope.Body.Get_Integration_Events_Response.Response_Data.Integration_Event.Background_Process_Instance_Data.Background_Process_Instance_Status_Reference.*ID[1],
	"payload": xmlDataCommon(payload.env#Envelope.env#Body.wd#Get_Integration_Events_Response.Response_Data.wd#Integration_Event.wd#Background_Process_Instance_Data.*wd#Background_Process_Message_Data, 'severity')
}
