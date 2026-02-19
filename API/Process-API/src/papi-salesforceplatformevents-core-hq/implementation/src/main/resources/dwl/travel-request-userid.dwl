%dw 2.0
/*
* INT 469 - Mapping file request spm travel request
* 20240724 - Marius Paraschiv + Mapping the payload for request body
* 20240926 - Marius Paraschiv + Update name of entry variable
* 20250407 - Marius Paraschiv + Add a new field code into custom4
* 20250929 - Marius Paraschiv + Update the mapping for some custom fields
* 20250930 - Marius Paraschiv + Update the common properties from global 
* 20251222 - Aurelia Cadar - Update custom3 and custom4 field mapping
*/
output application/json skipNullOn="everywhere"
fun spmTravelRequest(spmTravelRef, list) = (
    do {
        var inputReq = payload.data.payload
        fun structRef (structure) = {value: structure}
        var timing = {
            startDate: inputReq.SPM_StartDate__c,
            startTime: ((inputReq.SPM_StartTime__c as DateTime) as String {format: 'kk:mm'}) default '',
            endDate: inputReq.SPM_EndDate__c,
            endTime: ((inputReq.SPM_EndTime__c as DateTime) as String {format: 'kk:mm'}) default '',
        } 
        fun identificationRef(identRef: String): String = (identRef) match {
            case 'Y' -> Mule::p('469.properties.identification')
            else -> Mule::p('469.properties.reference')
        } 
        fun customRef(customObj) = ({
            custom14: structRef(customObj.SPM_TotalEstimatedCost__c),
            custom13: structRef(customObj.SPM_RecordID__c),  
            custom1: structRef(list.custom1Id reduce $),
            custom2: structRef(list.custom2Id reduce $),
            custom3: structRef(vars.concurTask.content[0].id),
            custom7: structRef(Mule::p('469.properties.custom7')),
            custom4: structRef(vars.concurGrant.content[0].id),
            custom8: structRef(Mule::p('469.properties.custom8'))
        })
     ---
    if (spmTravelRef != null)  {
        comment: inputReq.SPM_ApprovalComments__c,
        name: inputReq.SPM_TravelPlanName__c,
        policy: {
            id: identificationRef(inputReq.SPM_Emergency__c)
        }  
    } ++ customRef(inputReq) orderBy ((v, k) -> ((k scan /[0-9]+/)[0][0] default 0) as Number) ++ timing 
    else
        null
})
---
spmTravelRequest(payload, vars.customIds)