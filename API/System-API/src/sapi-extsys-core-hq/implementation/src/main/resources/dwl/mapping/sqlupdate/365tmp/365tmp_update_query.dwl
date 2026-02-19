%dw 2.0
/*
 * 20240715 - Aurelia Cadar - Update query for 365-1 Temp
 */
output application/json
---
{
    query: "UPDATE " ++ p("azure.config.genericorganizationtmp.table") ++ " SET Status = :status WHERE  Batch_id = :batchId AND PersonId = :personId;",
    params: payload.items map {
    	status: if($.status == "F") "F" else "P",
    	batchId: vars.eventQueryParams.batchId,
    	personId: $.payload.External_ID__c
    }
}