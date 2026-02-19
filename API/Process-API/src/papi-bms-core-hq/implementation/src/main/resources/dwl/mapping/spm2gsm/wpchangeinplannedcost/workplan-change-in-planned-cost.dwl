%dw 2.0
output application/json
---
{
    'projectId':          payload."implePlanSpmId"  as Number default null,
    'taskId':             payload."activitySpmId"   as Number default null,
    'pcLineId':           payload."spmId"           as Number default null,                  
    'amount':             payload."amountPlanned"   as Number default null,
    'recordTypeName':     payload."name" match {
        case 'Activity'       -> "Activities"
        case 'Workforce'      -> "Staff Cost"
        else                  -> null
    },
    'expenditureType' :   payload."category"       as String default null,
    'changeComments' :    payload."changeComments" as String default null,
    'changeReasonCode' :  payload."changeReason"   as String default null
}