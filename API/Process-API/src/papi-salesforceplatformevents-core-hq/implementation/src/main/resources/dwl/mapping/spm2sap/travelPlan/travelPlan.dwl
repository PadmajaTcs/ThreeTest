%dw 2.0
/*
* 20251003 - Marius Paraschiv + Create mapping function for data azure parameters
*/
output application/json
fun syncTravelStruct(travel, entry) = ( do {
    var plan = entry.SPM_All_Planning_Element__r.SPM_TaskNumber__c reduce $
    var data = travel.data.payload
    ---
    if (travel != null) {
        data: 'int' ++ (vars.integrationId default ''),
        work: data.SPM_WorkplanNumber__c, task: plan,
        award: data.SPM_ProposedAwardNumber__c
    }
    else null
})
---
syncTravelStruct(payload, vars.entries)
