%dw 2.0
output application/json
/*
 * 20230512 - Blagojche Rajchinoski: 
 * 20260108 - Aurelia Cadar - Removed AttachmentFilename, AttachmentDescription and AttachmentData
 * 20260112 - Aurelia Cadar - Used PascalCase
 */
---
{
    "EndUser": 
    {
        "Id": vars.originalPayload.Id,
        "FirstName": vars.originalPayload.FirstName,
        "LastName": vars.originalPayload.LastName,
        "Entity": vars.originalPayload.Entity,
        "EntityAcronym": vars.originalPayload.EntityAcronym,
        "Email": vars.originalPayload.Email
    },
    "SubjectIds": payload..SubjectId,
    "SearchId": vars.SearchId,
    "Comments": ""
}