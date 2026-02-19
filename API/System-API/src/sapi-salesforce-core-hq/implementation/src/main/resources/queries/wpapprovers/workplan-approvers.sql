SELECT 
Id,
SPM_FinancialApprover__r.npe5__Contact__r.SPM_ExternalID__c,
SPM_Workplan__r.SPM_ExternalID__c,
SPM_RoleApprovalLevel__c,
npe5_StartDate__c,
npe5_EndDate__c,
SPM_ExternalID__c
From SPM_WorkplanFinancialApprover__c
WHERE SPM_Workplan__r.id = ':id'