%dw 2.0
/*
* 20250929 - Marius Paraschiv + Mapping the request object and parameters
* 20251218 - Aurelia Cadar - Changed query to remove task and award
*/
output application/java
fun travelPlanStruct(travel, reference) = ( do {
    var data = "SELECT 
        cc.listName, 
        cc.listId, 
        cc.id as custom1Id,
        cc.shortCode as custom1Code,
        cc.value as custom1value,
        proj.id as custom2Id,
        proj.shortCode as custom2Code
    FROM 
        whoconcurlistitems cc
    INNER JOIN whoconcurlistitems proj on cc.id = proj.parentId
    WHERE 
        cc.listName = '*WHO CPTG'
        AND proj.listName = '*WHO CPTG'
        AND proj.shortCode = :projectCode
        AND cc.id = proj.parentId"
    ---
    if (travel != null) {
    query: data replace 'whoconcurlistitems' with reference,
    params: {
        projectCode: travel.work
    }}
    else null
})
---
travelPlanStruct(vars.eventQueryParams, Mule::p("azure.config.469.table"))