%dw 2.0
/*
* 24, 201, 25pe and 25 ap
* 20250616 - Marius Paraschiv + Mapping the queries for workplan and workforce plan
* 20250710 - Marius Paraschiv + Add the queries for spm pe and financial approval
* 20250728 - Marius Paraschiv + Update the query to be in conformity for sf query request
* 20250807 - Marius Paraschiv + Update the query use case for position and ampi name
* 20250811 - Marius Paraschiv + Update the query request for plan cost and add biennium
* 20250812 - Marius Paraschiv + Update the query request for approval plan event
* 20250814 - Marius Paraschiv + Update the query request for manager soql plan event
* 20250821 - Marius Paraschiv + Update the soql request for position regarding plan event
* 20250822 - Marius Paraschiv + Update the soql queries request for multiple platform events
* 20250825 - Marius Paraschiv + Update the soql queries request for position platform events
* 20250828 - Marius Paraschiv + Update the soql queries request for fundings platform events
* 20250905 - Marius Paraschiv + Update the soql queries manager regarding position events
* 20250909 - Marius Paraschiv + Add the spm external id in multiples salesforce query objects
* 20250917 - Marius Paraschiv + Update soql values for planned cost and funding source spm
* 20250923 - Marius Paraschiv + Add a new field external id for the position soql request
* 20250929 - Marius Paraschiv + Add the funding award distribution for both soql requests
* 20251013 - Marius Paraschiv + Eliminate the unused field spm task id from request soql
* 20251231 - Jerome Carton : updated query in function peApprovalStruct, var funding, with SPM_Status__c not in ('Rejected' ,'Submitted')
* 20260206 - Alex Stan : updated query in function workplanStruct, var funding, with SPM_Status__c not in ('Rejected' ,'Submitted')
*/
fun workplanStruct(spmWork, target) = ( do {
    fun plan(record) = record replace 'SPM_RecordID__c' with ("'" ++ spmWork.SPM_RecordID__c ++ "'")
    var approver = "SELECT
    Id, Name,
    SPM_FinancialApprover__r.npe5__Contact__r.Email,
    SPM_Workplan__r.SPM_WorkplanProjectNumber__c,
    SPM_Workplan__r.spm_externalid__c,
    spm_roleapprovallevel__c,
    spm_startdate__c,
    spm_enddate__c,
    spm_approvalamountupperthreshold__c,
    spm_externalid__c,
    spm_integrationstatus__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email
FROM
    SPM_WorkplanFinancialApprover__c
WHERE
    id = SPM_RecordID__c"
    var project = "SELECT
    Id,
    SPM_WorkplanProjectNumber__c,
    Name,
    Ampi__Description__c,
    spm_owningorgunit__r.external_id__c,
    SPM_OwningOrgUnit__r.SPM_CostCenter_External_ID__c,
    Spm_Status__c,
    Spm_Type__c,
 RecordTypeName__c,
        SPM_WorkPlanManager__r.Email, 
	SPM_ManagerEndDate__c,
	SPM_ManagerStartDate__c,
    Spm_Externalid__c,
    Spm_Startdate__c,
    Spm_Enddate__c,
SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
	SPM_Emergency__c,
    SPM_EmergencyGrade__c,
        SPM_EmergencyNames__r.SPM_ExternalID__c, 
    SPM_EmergencyProtractedAcute__c,
	WhoRegionalOffice__c,
    spm_integrationstatus__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email
FROM
    ampi__implementation_plan__c
WHERE
        RecordTypeName__c = 'Activity Workplan'
    AND id = SPM_RecordID__c"
    var workforce = "SELECT
    Id,
    SPM_WorkforcePlanNumber__c,
    Name,
    Ampi__Description__c,
    SPM_OwningOrgUnit__r.External_Id__c,
SPM_OwningOrgUnit__r.SPM_CostCenter_External_ID__c,
    Spm_Status__c,
    Spm_Type__c,
 RecordTypeName__c,
    SPM_ResponsibleOfficer__r.FederationIdentifier,
    spm_externalid__c,
SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
   SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodEndDate__c, 
   SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c, 
WhoRegionalOffice__c,
    spm_integrationstatus__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email
FROM
    ampi__implementation_plan__c
WHERE
        RecordTypeName__c = 'Workforce Plan'
    AND id = SPM_RecordID__c"
    var manager = "SELECT
    id,
    SPM_WorkplanProjectNumber__c,
    SPM_WorkforcePlanNumber__c,
    name,
    SPM_ResponsibleOfficer__r.FederationIdentifier,
SPM_WorkPlanManager__r.Email,
	SPM_ManagerEndDate__c,
	SPM_ManagerStartDate__c,
SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
   SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodEndDate__c, 
   SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c, 
   spm_startdate__c,
    spm_enddate__c,
    spm_integrationstatus__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email
FROM
    ampi__implementation_plan__c
WHERE id = 	SPM_RecordID__c"
    var financial = "
    SELECT
    id, Name,SPM_FinancialApprover__r.npe5__Contact__r.Name,  
    SPM_FinancialApprover__r.npe5__Contact__r.Email,
SPM_FinancialApprover__r.npe5__Contact__r.External_ID__c,   
    SPM_Workplan__r.SPM_WorkplanProjectNumber__c,
    SPM_Workplan__r.spm_externalid__c,
    spm_roleapprovallevel__c,
    spm_startdate__c,
    spm_enddate__c,
    spm_approvalamountupperthreshold__c,
    spm_externalid__c,
    spm_integrationstatus__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email
FROM
    SPM_WorkplanFinancialApprover__c 
where SPM_Workplan__r.Id = SPM_RecordID__c"
    var position = "SELECT 
  Id, 
  SPM_ActivityWorkplanType__c, 
  SPM_Task_ID__c, 
  SPM_RecordTypeDeveloperName__c, 
  SPM_TaskNumber__c, 
  ampi__Parent_Activity__c, SPM_OwningOrgUnit__r.External_ID__c,
ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.External_ID__c,
Name,
ampi__Description__c,
RecordType.Name,
ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c,
ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
ampi__Parent_Activity__r.SPM_TaskNumber__c,
ApprovalStatus__c,
ampi__Project_Objective__r.ampi__Parent_Project_Objective__r.SPM_ResultCode__c,
SPM_ResponsibleOfficer__r.FederationIdentifier,
SPM_OrgPath__c,
SPM_BudgetCentreOrgPath__c,
SPM_PBCycle__r.SPM_TimePeriod__r.name, 
SPM_WD_WorkplanTask_ID__C,
SPM_WD_WorkplanTaskHierarchy_ID__C,
SPM_WD_WorkplanTopTask_ID__C,
ampi__Planned_Start_Date__c,
ampi__Planned_End_Date__c,
ampi__Actual_Start_Date__c,
ampi__Actual_End_Date__c,
SPM_IntegrationStatus__c,
ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, 
ampi__Implementation_Plan__r.SPM_ResponsibleOfficer__r.FederationIdentifier,
SPM_OrgUnit__r.External_ID__c,
SPM_First_Level_Supervisor_Org_Unit__r.External_ID__c,
SPM_First_Level_Supervisor_Org_Unit__r.SPM_Location__c,
ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.CEM_WhoRegionalOffice__c, 
SPM_First_Level_Supervisor_Org_Unit__r.OwningEntity__c,
SPM_First_Level_Supervisor_Org_Unit__r.SPM_CostCenter_External_ID__c,
SPM_Role__r.SPM_ExternalID__c,
SPM_Role__r.Name,
SPM_FTE__c,
SPM_ContractType__c,
SPM_Duty_Station__r.Name,
SPM_ManuallyInputProjectedPlannedCost__c,
SPM_Grade__c,
SPM_DayRate__c,
SPM_DailyRate__c,
SPM_PositionPlanningElementStatus__c,
SPM_PositionStatus__c,
SPM_CurrentManager1__c,
SPM_Manager1__r.Name,
SPM_EffectiveDate__c,
SPM_OccupantName__r.SPM_EmployeeNumber__c,
SPM_Comments__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email,
(SELECT SPM_ResultOutput__c,  SPM_Segment__c, SPM_Segment__r.Name, SPM_Contribution__c, SPM_OrgUnit__c, SPM_OrgUnit__r.Name, SPM_OrgUnit__r.CEM_Abbreviation__c,SPM_OrgUnit__r.External_ID__c, SPM_AmountPlanned__c FROM Planned_Costs__r)
FROM 
  ampi__Activity__c
WHERE  
  SPM_RecordTypeDeveloperName__c not in('SPM_OrgUnit', 'SPM_Output')
and ampi__Status__c='Approved'
AND 
  ampi__Implementation_Plan__c = SPM_RecordID__c"
    var costplan = "SELECT  Id, 
SPM_PlanningElement__c,SPM_PlanningElement__r.id,SPM_PlanningElement__r.Name,SPM_PlanningElement__r.SPM_TaskNumber__c, 
  SPM_ResultOutput__c,  SPM_Segment__c, SPM_Segment__r.Name, SPM_Contribution__c, SPM_OrgUnit__c, SPM_OrgUnit__r.Name,SPM_OrgUnit__r.External_ID__c,SPM_OrgUnit__r.CEM_Abbreviation__c,  SPM_AmountPlanned__c, SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_StartDate__c,SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c,SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodEndDate__c,SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_EndDate__c, SPM_Type__c,SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, SPM_Description__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email,
SPM_ExternalID__c
FROM SPM_PlannedCost__c 
WHERE SPM_PlanningElement__r.ampi__Status__c ='Approved'
AND SPM_PlanningElement__r.ampi__Implementation_Plan__c = SPM_RecordID__c"

    var funding = "SELECT id,SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Status__c, Name, SPM_PlanningElementName__c, SPM_BudgetCycle__c,  SPM_Award__r.CEM_AwardNumber__c, SPM_Funding_Source_Number__c, SPM_FundingAmount__c, SPM_FundingEndDate__c,  SPM_FundingStartDate__c, SPM_PlannedCost__r.id , SPM_PlannedCost__r.name,SPM_FundingAwardDistributionBC__c,SPM_PlannedCost__r.SPM_OrgUnit__r.SPM_CostCenter_External_ID__c,SPM_PlannedCost__r.SPM_OrgUnit__r.CEM_Abbreviation__c,SPM_FundingType__c,SPM_PlannedCost__r.SPM_ResultOutput__c,SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c , SPM_PlannedCost__r.SPM_Segment__r.Name,SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c,SPM_IntegrationStatus__c,SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OrgPath__c,SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.Name,  CurrencyIsoCode,  SPM_PlanName__c, SPM_FundingPercentage__c,  SPM_PlannedCost__r.SPM_PlanningElement__r.RecordType.Name, SPM_Award__r.CEM_Fund__r.CEM_FundCategory__C,   SPM_FundingAwardDistribution__r.CEM_Instalment__r.Name, SPM_FundingAwardDistribution__r.CEM_Instalment__r.External_ID__c,  CreatedDate, CreatedBy.Email, LastModifiedDate, LastModifiedBy.Email, SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c, SPM_PlannedCost__r.SPM_PlanningElement__r.SPM_TaskNumber__c, SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.External_ID__c, SPM_ChangeComment__c, SPM_ExternalID__c,
SPM_FundingAwardDistribution__r.CEM_BudgetCentre__r.External_ID__c
FROM SPM_FundingSource__c 
WHERE SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Status__c ='Approved'
AND SPM_Status__c not in ('Rejected' ,'Submitted')
AND SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__c = SPM_RecordID__c"

    var biennium = "SELECT 
SPM_PBCycle__r.SPM_TimePeriod__r.name
from ampi__Activity__c where ampi__Implementation_Plan__c =SPM_RecordID__c
group by SPM_PBCycle__r.SPM_TimePeriod__r.name"
    /*
     * INT24
     */
    ---
    target match {
        case 'B33' -> plan(project)
        case 'BM' -> plan(biennium)
        case 'B34' -> plan(workforce)
        case 'B36' -> plan(manager)
		case 'B35' -> plan(approver)
        case 'B38' -> plan(financial)
		case 'B40' -> plan(position)
        case 'B41' -> plan(costplan)
		case 'B42' -> plan(funding)
        else -> ''
}})
fun peApprovalStruct(peTask, worker) = ( do {
    fun plan(record) = record replace 'SPM_RecordID__c' with ("'" ++ peTask.SPM_RecordID__c ++ "'") 
    var tasks = "SELECT 
  Id, 
  SPM_ActivityWorkplanType__c, 
  SPM_Task_ID__c, 
  SPM_RecordTypeDeveloperName__c, 
    ampi__Parent_Activity__c, SPM_OwningOrgUnit__r.External_ID__c,
Name,
ampi__Description__c,
SPM_TaskNumber__c,
RecordType.Name,
ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c,
ampi__Parent_Activity__r.SPM_TaskNumber__c,
ApprovalStatus__c,
ampi__Project_Objective__r.ampi__Parent_Project_Objective__r.SPM_ResultCode__c,
SPM_ResponsibleOfficer__r.FederationIdentifier,
SPM_OrgPath__c,
SPM_BudgetCentreOrgPath__c,
SPM_PBCycle__r.SPM_TimePeriod__r.name, 
SPM_WD_WorkplanTask_ID__C,
SPM_WD_WorkplanTaskHierarchy_ID__C,
SPM_WD_WorkplanTopTask_ID__C,
ampi__Planned_Start_Date__c,
ampi__Planned_End_Date__c,
ampi__Actual_Start_Date__c,
ampi__Actual_End_Date__c,
SPM_IntegrationStatus__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email,
SPM_ExternalID__c,
(SELECT SPM_ResultOutput__c,  SPM_Segment__c, SPM_Segment__r.Name, SPM_Contribution__c, SPM_OrgUnit__c, SPM_OrgUnit__r.Name, SPM_OrgUnit__r.CEM_Abbreviation__c,SPM_OrgUnit__r.External_ID__c, SPM_AmountPlanned__c FROM Planned_Costs__r)
FROM 
  ampi__Activity__c
WHERE ID= SPM_RecordID__c"
    var positions = "SELECT 
id,
name,
SPM_TaskNumber__c,
RecordType.Name,
ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, SPM_OwningOrgUnit__r.External_ID__c,
ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.External_ID__c,
ampi__Parent_Activity__r.SPM_TaskNumber__c,
ApprovalStatus__c,
ampi__Implementation_Plan__r.SPM_ResponsibleOfficer__r.FederationIdentifier,
SPM_OrgPath__c,
SPM_BudgetCentreOrgPath__c,
ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c, 
SPM_WD_WorkplanTask_ID__C,
SPM_WD_WorkplanTaskHierarchy_ID__C,
SPM_WD_WorkplanTopTask_ID__C,
ampi__Planned_Start_Date__c,
ampi__Planned_End_Date__c,
ampi__Actual_Start_Date__c,
ampi__Actual_End_Date__c,
SPM_IntegrationStatus__c,
SPM_OrgUnit__r.External_ID__c,
SPM_First_Level_Supervisor_Org_Unit__r.External_ID__c,
SPM_First_Level_Supervisor_Org_Unit__r.SPM_Location__c,
ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.CEM_WhoRegionalOffice__c, 
SPM_First_Level_Supervisor_Org_Unit__r.OwningEntity__c,
SPM_First_Level_Supervisor_Org_Unit__r.SPM_CostCenter_External_ID__c,
SPM_Role__r.SPM_ExternalID__c,
SPM_Role__r.Name,
SPM_FTE__c,
SPM_ContractType__c,
SPM_Duty_Station__r.Name,
SPM_ManuallyInputProjectedPlannedCost__c,
SPM_Grade__c,
SPM_DayRate__c,
SPM_DailyRate__c,
SPM_PositionPlanningElementStatus__c,
SPM_PositionStatus__c,
SPM_CurrentManager1__c,
SPM_Manager1__r.Name,
SPM_EffectiveDate__c,
SPM_OccupantName__r.SPM_EmployeeNumber__c,
SPM_Comments__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email,
SPM_ExternalID__c,
(SELECT SPM_ResultOutput__c,  SPM_Segment__c, SPM_Segment__r.Name, SPM_Contribution__c, SPM_OrgUnit__c, SPM_OrgUnit__r.Name, SPM_OrgUnit__r.CEM_Abbreviation__c,SPM_OrgUnit__r.External_ID__c, SPM_AmountPlanned__c, SPM_ExternalID__c FROM Planned_Costs__r)
FROM ampi__Activity__c 
WHERE  id = SPM_RecordID__c"
    var planned = "SELECT  Id, 
SPM_PlanningElement__c,SPM_PlanningElement__r.id,SPM_PlanningElement__r.Name,SPM_PlanningElement__r.SPM_TaskNumber__c, 
  SPM_ResultOutput__c,  SPM_Segment__c, SPM_Segment__r.Name, SPM_Contribution__c, SPM_OrgUnit__c, SPM_OrgUnit__r.Name,SPM_OrgUnit__r.External_ID__c,SPM_OrgUnit__r.CEM_Abbreviation__c,  SPM_AmountPlanned__c, SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_StartDate__c,SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c,SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodEndDate__c,SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_EndDate__c, SPM_Type__c,SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, SPM_Description__c,
    CreatedDate, 
    CreatedBy.Email,
    LastModifiedDate, 
    LastModifiedBy.Email,
SPM_ExternalID__c
FROM SPM_PlannedCost__c 
WHERE SPM_PlanningElement__r.id = SPM_RecordID__c"
    var funding = "SELECT 
ID,
SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Status__c,
Name,
SPM_PlanningElementName__c,
SPM_BudgetCycle__c,
SPM_Award__r.CEM_AwardNumber__c,
SPM_Funding_Source_Number__c,
SPM_FundingAmount__c,
SPM_FundingEndDate__c,
SPM_FundingStartDate__c,
SPM_PlannedCost__r.Id,
SPM_PlannedCost__r.Name,
SPM_FundingAwardDistributionBC__c,
SPM_PlannedCost__r.SPM_OrgUnit__r.SPM_CostCenter_External_ID__c,
SPM_FundingType__c,
SPM_PlannedCost__r.SPM_ResultOutput__c,
SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c,
SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c,
SPM_IntegrationStatus__c,
SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OrgPath__c,
SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.Name,
CurrencyIsoCode,
SPM_PlanName__c,
SPM_FundingPercentage__c,
SPM_PlannedCost__r.SPM_PlanningElement__r.RecordType.Name,
SPM_Award__r.CEM_Fund__r.CEM_FundCategory__C,
SPM_FundingAwardDistribution__r.CEM_Instalment__r.Name,
SPM_FundingAwardDistribution__r.CEM_Instalment__r.External_ID__c,
CreatedDate,
CreatedBy.Email,
LastModifiedDate,
LastModifiedBy.Email,
SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
SPM_PlannedCost__r.SPM_PlanningElement__r.SPM_TaskNumber__c,
SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.External_ID__c,
 SPM_ChangeComment__c,
 SPM_ExternalID__c,
 SPM_PlannedCost__r.SPM_OrgUnit__r.CEM_Abbreviation__c,
 SPM_PlannedCost__r.SPM_Segment__r.Name,
SPM_FundingAwardDistribution__r.CEM_BudgetCentre__r.External_ID__c
FROM SPM_FundingSource__c 
WHERE SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Status__c ='Approved'
AND SPM_Status__c not in ('Rejected' ,'Submitted')
AND SPM_PlannedCost__r.SPM_PlanningElement__r.Id= SPM_RecordID__c"
    /* INT25:
     * tasks is B22
     * positions is B24
     * planned is B26
     * funding is B25
     */
    ---
    worker match {
        case 'tasks' -> plan(tasks)
		case 'position' -> plan(positions)
        case 'planned' -> plan(planned)
		case 'funding' -> plan(funding)
		else -> ''
}})