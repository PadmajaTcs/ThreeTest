%dw 2.0
output application/json

---
{
    implePlanSpmId:   payload[0].ampi__Activity__r.ampi__Implementation_Plan__r.SPM_ExternalID__c as Number default null,
    spmId:            payload[0].SPM_External_ID__c                                               as Number default null,
    activitySpmId:    payload[0].ampi__Activity__r.SPM_ExternalID__c                              as Number default null,
    category:         payload[0].ampi__Category__c                                                as String default null,
    amountPlanned:    payload[0].ampi__Amount_Planned__c                                          as Number default null, 
    changeReason :    payload[0].SPM_ChangeReason__c                                              as String default null,
    changeComments :  payload[0].SPM_ChangeComment__c                                             as String default null,
    name:             payload[0].Name                                                             as String default null
}
