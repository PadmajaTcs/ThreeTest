%dw 2.0
output application/json
---
{
    query: "UPDATE " ++ p("azure.config.1106-2.businessTitlesTable") ++ " SET [Status] = :status, [Error_Message] = :errorMessage WHERE [Batch_id] = :batchId AND [Worker_Reference] = :employeeId;",
    params: payload map {
    	status: $.status,
    	errorMessage: $.errorMessage,
    	batchId: vars.eventQueryParams.batchId,
    	employeeId: $.employeeId
    }
}