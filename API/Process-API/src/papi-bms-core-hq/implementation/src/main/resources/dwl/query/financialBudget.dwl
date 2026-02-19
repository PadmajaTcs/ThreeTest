%dw 2.0
output application/json
---
{
	"query": "select id, 
              Name, 
              SPM_PlanningElementName__c,
              SPM_BudgetCycle__c,  
              SPM_Award__r.CEM_AwardNumber__c, 
              SPM_Funding_Source_Number__c, 
              SPM_FundingAmount__c, 
              SPM_FundingEndDate__c,  
              SPM_FundingStartDate__c, 
              SPM_FundingAwardDistributionBC__c,
              SPM_PlannedCost__r.SPM_OrgUnit__r.SPM_CostCenter_External_ID__c,
              SPM_FundingType__c,
              SPM_PlannedCost__r.SPM_ResultOutput__c,
              SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c , 
              SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c,
              SPM_IntegrationStatus__c,
              SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OrgPath__c,SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.SPM_Entity__c, 
              CurrencyIsoCode,  SPM_PlanName__c, 
              SPMFundingPercentage__c, 
              SPM_PlannedCost__r.SPM_PlanningElement__r.RecordType.Name, SPM_Award__r.CEM_Fund__r.CEM_FundCategory__C, 
              LastModifiedDate, 
              CreatedDate 
              from SPM_FundingSource__c where Name = " ++ "'" ++ vars.fundingSourceID ++ "'"
}