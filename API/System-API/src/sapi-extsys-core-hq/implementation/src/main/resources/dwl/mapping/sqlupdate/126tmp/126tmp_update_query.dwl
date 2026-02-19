%dw 2.0
import * from dw::core::Strings
/*
 * 20250703 - Aurelia Cadar - Update query for 126ctmp
 * 20250714 - Aurelia Cadar - personId mapping fix
 * 20250716 - Aurelia Cadar - mapping fix for processed and failed records
 */
output application/json
---
{
    query: "UPDATE " ++ p("azure.config.workerdatatmp.table") ++ " SET Status = :status" ++ (if($.status == "F") " AND Error_Message = :errorMessage" else "") ++ " WHERE Batch_id = :batchId AND PersonId = :personId;",
    params: payload.items map (if($.status == "F") {
    	status: "F",
    	batchId: vars.eventQueryParams.batchId,
    	personId: substringAfter($.payload.External_ID__c, "SPM_"),
    	errorMessage: $.error
    } else {
    	status: "P",
    	batchId: vars.eventQueryParams.batchId,
    	personId: substringAfter($.External_ID__c, "SPM_")
    })
}