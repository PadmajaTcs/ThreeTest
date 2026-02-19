%dw 2.0
/*
 * 20250910 - Aurelia Cadar - Documents response mapping file
 */
output application/json
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
fun xmlDataCommon(xmlRefs, event) = (do {
    fun namesRefs(names, points) = names filter ((int, inx) -> int.@'type' == points) reduce $
    fun sevSystem(com) = {
        dateTime: com.Timestamp,
        severity: namesRefs(com.Severity_Level_Reference.*ID, 'Message_Severity_Level'),
        message: com.Message_Summary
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
    totalPages: payload.env#Envelope.env#Body.wd#Get_Event_Documents_Response.wd#Response_Results.wd#Total_Pages as Number,
    payload: (xmlDataCommon(payload.env#Envelope.env#Body.wd#Get_Event_Documents_Response.wd#Response_Data.wd#Event_Documents.*wd#Repository_Document, 'document'))
} 