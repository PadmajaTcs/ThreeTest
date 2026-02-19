%dw 2.0
output application/json
---
{
    query: "SELECT * from " ++ p("azure.config.365tmp.table") ++ " WHERE Batch_Id = :batchId AND ADF_error is " ++ (if(vars.eventQueryParams.adfError == "null") "NULL" else "NOT NULL"),
    params: {
        batchId: vars.eventQueryParams.batchId
    }
}
