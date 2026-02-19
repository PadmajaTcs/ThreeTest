%dw 2.0
/*
 * 20250910 - Aurelia Cadar - Messages response mapping file
 */
output application/json
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
fun xmlDataCommon(xmlRefs, event) = (do {
    fun namesRefs(names, points) = names filter ((int, inx) -> int.@'type' == points) reduce $
    fun sevSystem(com) = {
        dateTime: com.Timestamp,
        severity: com.Severity,
        message: com.Message_Summary,
        lineNumber: com.Line_Number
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
    payload: xmlDataCommon(payload.env#Envelope.env#Body.wd#Get_Import_Process_Messages_Response.Response_Data.*wd#Import_Process_Message.*wd#Import_Process_Message_Data, 'severity'),
    backgroundProcessWid: (payload.env#Envelope.env#Body.wd#Get_Import_Process_Messages_Response.wd#Request_Criteria.wd#Import_Process_Reference.*ID[?($.@"type" == "WID")])[0]
}