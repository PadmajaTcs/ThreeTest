%dw 2.0
output application/json

---
{
    contactSpmExtId:   payload[0].SPM_FinancialApprover__r.npe5__Contact__r.SPM_ExternalID__c as String default null,
    workPlanSpmExtId:  payload[0].SPM_Workplan__r.SPM_ExternalID__c                           as String default null,
    approvalRoleLevel: payload[0].SPM_RoleApprovalLevel__c                                    as String default null,
    startDate:         payload[0].npe5_StartDate__c                                           as Date default null,
    endDate:           payload[0].npe5_EndDate__c                                             as Date default null,
    spmExtId:          payload[0].SPM_ExternalID__c                                           as String default null
}
