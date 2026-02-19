%dw 2.0
output application/json
var events = ["reminder1Flag", "reminder1SentDate", "reminder2Flag", "reminder2SentDate", "reminder3Flag", "reminder3SentDate", "delinFlag", "delinDate"]
fun updateParams(params) = [("REMINDER_1_FLAG = :reminder1Flag") if(!isEmpty(params.reminder1Flag)), ("REMINDER_2_FLAG = :reminder2Flag") if(!isEmpty(params.reminder2Flag)), ("REMINDER_3_FLAG = :reminder3Flag") if(!isEmpty(params.reminder3Flag)), ("REMINDER_1_SENT_DATE = :reminder1SentDate") if(!isEmpty(params.reminder1SentDate)), ("REMINDER_2_SENT_DATE = :reminder2SentDate") if(!isEmpty(params.reminder2SentDate)), ("REMINDER_3_SENT_DATE = :reminder3SentDate") if(!isEmpty(params.reminder3SentDate)), ("DELIN_FLAG = :delinFlag") if(!isEmpty(params.delinFlag)), ("DELIN_DATE = :delinDate") if(!isEmpty(params.delinDate))]
var params = payload filterObject ((params, notion, knowIn) -> !isBlank(params)) mapObject (costs, level) ->
        ((level): costs) if (events contains level as String) 
---
{
    query: "UPDATE " ++ p("azure.config.472.table") ++ " SET " ++ (updateParams(payload) joinBy(", ")) ++ " WHERE REQUEST_ID = '" ++ vars.eventQueryParams.requestId ++ "';",
    params: params
}