%dw 2.0
/*
 * 20250926 - Aurelia Cadar - Employee data query mapping file
 * 20251128 - Aurelia Cadar - Added new attributes in statusQuery
 */
var xmlQuery = "SELECT [Worker_Reference], [XMLSection] from " ++ p("azure.config.1106-2.businessTitlesTable") ++ " WHERE [Batch_id] = :batchId and Status not in('F')"
var statusQuery = "SELECT STAFF_NUMBER, STATUS_FLAG, ERROR_MESSAGE, HIRE_REHIRE_FLAG, ENTRY_ON_DUTY_WHO, PER_ASSIG_CHANGES, ASSI_EFFECTIVE_START_DATE, PER_EFFECTIVE_DATE FROM " ++ p("azure.config.1106-2.employeeTable") ++ " WHERE [Batch_id] = :batchId"
output application/json
---
{
    query: if(vars.eventQueryParams.query == "status") statusQuery else xmlQuery,
    params: {
        batchId: vars.eventQueryParams.batchId
    }
}
