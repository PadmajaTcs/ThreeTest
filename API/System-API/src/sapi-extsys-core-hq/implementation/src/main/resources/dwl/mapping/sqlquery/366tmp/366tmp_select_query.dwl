%dw 2.0
var activityFields = "SPM_ExternalID__c, SPM_OccupancyStatus__c, SPM_PrimaryIncumbant__c, SPM_PositionNumber__c"
output application/json
---
{
    query: "SELECT " ++ (if(vars.eventQueryParams.fields == "activity") activityFields else "*") ++ " from " ++ p("azure.config.366tmp.table") ++ " WHERE Batch_Id = :batchId AND ADF_error is " ++ (if(vars.eventQueryParams.adfError == "null") "NULL" else "NOT NULL"),
    params: {
        batchId: vars.eventQueryParams.batchId
    }
}
