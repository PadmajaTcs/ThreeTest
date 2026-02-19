
/*
* INT 469 - Mapping file salesforce generic
* 20240926 - Marius Paraschiv + Define a structure for salesforce mapping
*/
fun reqStructureSales(reqSalesRef) = ( do {
        var orgRef =  reqSalesRef.data.payload
    ---
    if (reqSalesRef != null) {
        "objectName": orgRef.SPM_ObjectName__c,
        "objectId": "Id",
        "targetId": "wd",
        "details": {
            "SPM_IntegrationStatus__c": "",
            "SPM_ExternalID__c": "",
            "Id": orgRef.SPM_RecordID__c,        
    }}
    else 
        null
})