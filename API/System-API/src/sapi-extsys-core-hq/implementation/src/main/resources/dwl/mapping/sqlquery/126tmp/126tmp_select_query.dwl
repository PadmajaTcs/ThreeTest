%dw 2.0
output application/json
---
{
    query: "SELECT * from " ++ p("azure.config.126tmp.table") ++ " WHERE Batch_Id = :batchId",
    params: {
        batchId: vars.eventQueryParams.batchId
    }
}
