SELECT Id,NAME, 
SPM_External_ID__c,
ampi__Activity__r.SPM_ExternalID__c,
ampi__Activity__r.ampi__Implementation_Plan__r.SPM_ExternalID__c,
ampi__Activity__r.ampi__Implementation_Plan__r.recordtype.NAME,
ampi__Category__c,
ampi__Amount_Planned__c,
SPM_ChangeReason__c,
SPM_ChangeComment__c
FROM   ampi__financial__c
WHERE id = ':id'