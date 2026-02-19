%dw 2.0
/*
* 24, 201, 25pe and 25 ap
* 20250620 - Marius Paraschiv + Mapping the payload to json output
* 20250710 - Marius Paraschiv + Add the mapping for spm pe and plan approval
* 20250721 - Marius Paraschiv + Add function mapping reference query batch
* 20250811 - Marius Paraschiv + Update the mapping values for spm event type
* 20250811 - Marius Paraschiv + Eliminate the unused field and add task nr 
* 20250812 - Marius Paraschiv + Update the mapping for task nr and biennium
* 20250814 - Marius Paraschiv + Update the function of spm workforce plan number
* 20250821 - Marius Paraschiv + Update the subfunctions for workplan and workforce
* 20250821 - Marius Paraschiv + Update the mapping fields for organization and plan prop
* 20250822 - Marius Paraschiv + Update funding source mapping for workplan and workforce
* 20250822 - Marius Paraschiv + Update the mapping for program budget cycle and tasks
* 20250822 - Marius Paraschiv + Elimminate unused fields regarding start and end date
* 20250825 - Marius Paraschiv + Update the mapping for field budeget center identifier
* 20250826 - Marius Paraschiv + Update mapping for planned regarding the staff costs
* 20250826 - Marius Paraschiv + Update the mapping for spm record pc field for functions
* 20250826 - Marius Paraschiv + Update the mapping for spm record regarding task number
* 20250828 - Marius Paraschiv + Update the mapping for top task fields regarding pb cycle
* 20250828 - Marius Paraschiv + Apply new change regarding funtionlity of funding percentage
* 20250905 - Marius Paraschiv + Update mapping field regarding parent position number
* 20250908 - Marius Paraschiv + Adjust the mapping function regarding position status
* 20250908 - Marius Paraschiv + Update event type function mapping regarding the external id
* 20250912 - Marius Paraschiv + Apply new change regarding event type for funding source
* 20250917 - Marius Paraschiv + Add new field regarding planned cost for both integrations
* 20250923 - Marius Paraschiv + Update mapping for event type and external id of positions 
* 20250929 - Marius Paraschiv + Apply new change mapping for the funding plan organization
* 20250930 - Marius Paraschiv + Update spm parent task reference regarding the task mapping
* 20251113 - Marius Paraschiv + Add a new case of mapping regarding the spm position grade
* 20251130 - Jerome Carton : TASK_DESCRIPTION should be truncated to 250 characters for Task and Position. Updated function functions task() and subtask()
* 20251211 - Jerome Carton : sizeOf() counts \n as 1 character instead of 2 (CR+LF). Updated names and namesOf
* 20251212 - Marius Paraschiv + update the data size limit of task description field
* 20251212 - Marius Paraschiv + update the mail to lower values regrading email fields
* 20251212 - Jerome Carton : Use replaceemailending for LAST_UPDATED_BY_EMAIL and CREATED_BY_EMAIL
* 20251215 - Jerome Carton: Requested to apply replaceemailending to ROLE_APPROVER_EMAIL
* 20251216 - Jerome Carton: Change Compliance officer to Compliance Officer + manage special case for sfdeploymentteam@who.int + names(top.Name, 20) --> names(top.Name, 15)
* 20251216 - Alex Stan: for approvers check SPM_ExternalID__c for PROJECT_PARTY_ID + EVENT_TYPE
* 20260102 - Jerome Carton: COMMENTS: names(plans.SPM_Description__c,240), names(comment.SPM_ChangeComment__c,240), namesOfs(plan.SPM_Description__c, 240) and namesOfs(source.SPM_ChangeComment__c,240),
* 20260105 - Jerome Carton: updated names and namesOf to count the string length by byte and not by characters anymore
* 20260108 - Alex Stan: add case 'Closed' to grades() and grade() for POSITION_STATUS mapping 
* 20260112 - Jerome Carton: Added trim() and truncate to 60 for PLAN_PROP_POS_TITLE
* 20260116 - Jerome Carton: PLAN_PROP_POS_PLANNING_NOTES: names(header.SPM_Comments__c,250)
* 20260126 - Alex Stan add OWNING_PROJECT_ID mapping in position
* 20260128 - Alex Stan update mapping position for TASK_ID with SPM_WD_WorkplanTask_ID__C
*/
import * from dw::core::Strings
fun workplanWorkforceStr(target, workforce, owning) = ( do {
    fun timing(time) = (time as LocalDateTime) as String {format: "dd-MMM-yyyy HH:mm:ss"}
    fun date(dates) = (dates as Date) as String {format: "dd-MMM-yyyy"}
    fun activity(plan, spm) = if(spm == 'Activity Workplan') plan else null
    /*fun names(substr, oct) = if(substr != null and sizeOf(substr) > oct) 
        substring(substr, 0, oct) else substr*/
	/*fun names(substr, oct) = 
	    do {
	        var clean = if (substr != null)
	                        substr replace /(\r\n|\n)/ with ""
	                    else
	                        null
	        ---
	        if (clean != null and sizeOf(clean) > oct)
	            substring(clean, 0, oct)
	        else
	            clean
	}*/
	fun names(substr, oct) = 
	    if (substr == null)
            null
        else
            do {
			var maxBytes = oct
			var original = substr replace /(\r\n|\n)/ with ""
			var utf8Bytes = original as Binary { encoding: "UTF-8" }
	        ---
	        if (sizeOf(utf8Bytes) > maxBytes)
	            ((utf8Bytes[0 to maxBytes - 1]) as String {encoding: "UTF-8"}) replace "\uFFFD" with ""
	        else
	            original
	}
	fun replaceemailending(email, findText, replaceBy) =
    	if (email == null)
        	null
    	else if (email endsWith findText)
	        (email replace findText with replaceBy)
	    else email
    fun status(state) = state match { case 'Approved' -> 'APPROVED' case 'Closed' -> 'CLOSED' else -> '' }
    fun owns(inner) = if(inner contains('CEM_INT_')) substringAfter(inner, 'CEM_INT_') else inner 
    fun funcs(event) = if(['Workplan_New', 'Workforce_New'] contains event) 'CREATE' else 'UPDATE'
    fun emergency(grade) = grade match {
        case 'Grade 1' -> 'G1' case 'Grade 2' -> 'G2' 
        case 'Grade 3' -> 'G3' case 'Non-Graded' -> 'Ungraded'
        case 'Protracted 1' -> 'P1' case 'Protracted 2' -> 'P2'
        case 'Protracted 3' -> 'P3' else -> ''}
    fun federation(number, workplan, reference) = if(number == null) workplan else reference
    fun function(event) = if(['Workplan_New', 'Workforce_New'] contains event) 'CREATE' else 'CREATE'
    fun forceplan(force, plan) = if(plan == 'Workforce Plan') force else null
    fun appovalrole(roles) = roles match {
        case '1' -> '2000' case '2' -> '2001'
        case '3' -> '2002' case '4' -> '2003'
        case '5' -> '2004' case '6' -> '3006'
        case 'Compliance Officer' -> '2006' else -> ''}
    fun dataEmail(dates) = {
        LAST_UPDATE_DATE: timing(dates.LastModifiedDate) default '',
        //LAST_UPDATED_BY_EMAIL: dates.LastModifiedBy.Email,
        LAST_UPDATED_BY_EMAIL: replaceemailending(dates.LastModifiedBy.Email, '@unitaid.who.int', '@who.int'),
        //CREATED_BY_EMAIL: dates.CreatedBy.Email,
        //CREATED_BY_EMAIL: replaceemailending(dates.CreatedBy.Email, '@unitaid.who.int', '@who.int'),
        CREATED_BY_EMAIL: replaceemailending(replaceemailending(dates.CreatedBy.Email,'sfdeploymentteam@who.int',dates.LastModifiedBy.Email), '@unitaid.who.int', '@who.int'),
        CREATION_DATE: timing(dates.CreatedDate) default '' }
    fun grades(grade) = grade match {
        case 'New' -> 'N' case 'Filled' -> 'O' case 'Open' -> 'V' case 'Occupied' -> 'O' case 'Vacant' -> 'V' case 'Closed' -> 'V'
        else -> '' }
    fun taskName(task: Array) = task filter ((tfs) -> tfs != '') joinBy '-'
    fun workfinancial(planapp) = dataEmail(planapp) ++ {
        PROJECT_NAME: names(planapp.Name, 30),
        PROJECT_STATUS: status(planapp.SPM_Status__c),
        LONG_NAME: planapp.Name,
        DESCRIPTION: planapp.ampi__Description__c,
        BIENNIUM: planapp.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
        BUDGET_CENTER_ID: (owns(planapp.SPM_OwningOrgUnit__r.External_ID__c) as Number) default "",
        PROJECT_ID: if(planapp.SPM_ExternalID__c != null) planapp.SPM_ExternalID__c else null,
        EVENT_TYPE: funcs(workforce.payload.SPM_EventType__c),
        SPM_PROJ_INTERFACE_ID: workforce.event.EventUuid,
        SPM_PROJ_RECORD_ID: planapp.Id
    }
    fun project(work) = work map ((extern, inxFs) -> {
        PROJECT_NUMBER: activity( extern.SPM_WorkplanProjectNumber__c, extern.RecordTypeName__c),
        PROJECT_TYPE: extern.RecordTypeName__c match { case 'Activity Workplan' -> 'Activity Workplan' else -> '' },
        SPM_EMERGENCY_GRADE: emergency(extern.SPM_EmergencyGrade__c),
        SPM_EMERGENCY_ID: extern.SPM_EmergencyNames__r.SPM_ExternalID__c,
        START_DATE: date(extern.SPM_StartDate__c as Date) default null,
        END_DATE: date(extern.SPM_EndDate__c as Date) default null,
    } ++ workfinancial(extern))
    fun planforce(unitfs) = unitfs map ((record, insTs) -> {
        PROJECT_NUMBER: forceplan(record.SPM_WorkforcePlanNumber__c, record.RecordTypeName__c),
        START_DATE: date(record.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c as Date) default null,
        END_DATE: date(record.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodEndDate__c as Date) default null,
        PROJECT_TYPE: record.RecordTypeName__c match { case 'Workforce Plan' -> 'Workforce Plan' else -> '' }} ++ workfinancial(record))
    fun manager(target) = target map ((project, andInx) -> {
        PROJECT_NUMBER: if(project.SPM_WorkforcePlanNumber__c == null) project.SPM_WorkplanProjectNumber__c else project.SPM_WorkforcePlanNumber__c,
        //ROLE_APPROVER_EMAIL: lower(federation(project.SPM_WorkforcePlanNumber__c, project.SPM_WorkPlanManager__r.Email, project.SPM_ResponsibleOfficer__r.FederationIdentifier)),
        ROLE_APPROVER_EMAIL: replaceemailending(lower(federation(project.SPM_WorkforcePlanNumber__c, project.SPM_WorkPlanManager__r.Email, project.SPM_ResponsibleOfficer__r.FederationIdentifier)), '@unitaid.who.int', '@who.int'),
        PROJECT_ROLE_TYPE: 'PROJECT MANAGER',
        ROLE_START_DATE: date(federation(project.SPM_WorkforcePlanNumber__c, project.SPM_ManagerStartDate__c, project.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c)),
        ROLE_END_DATE: date(federation(project.SPM_WorkforcePlanNumber__c, project.SPM_ManagerEndDate__c, project.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodEndDate__c)),
        EVENT_TYPE: funcs(workforce.payload.SPM_EventType__c),
        SPM_PROJ_INTERFACE_ID: workforce.event.EventUuid,
        SPM_PROJ_FIN_RECORD_ID: project.Id,
    } ++ dataEmail(project))
    fun approver(event) = event map ((finance, refInx) -> {
        PROJECT_NUMBER: finance.SPM_Workplan__r.SPM_WorkplanProjectNumber__c,
        //ROLE_APPROVER_EMAIL: finance.SPM_FinancialApprover__r.npe5__Contact__r.Email,
        ROLE_APPROVER_EMAIL: replaceemailending(finance.SPM_FinancialApprover__r.npe5__Contact__r.Email, '@unitaid.who.int', '@who.int'),
        PROJECT_ROLE_TYPE: appovalrole(finance.SPM_RoleApprovalLevel__c),
        ROLE_START_DATE: date(finance.SPM_StartDate__c),
        ROLE_END_DATE: date(finance.SPM_EndDate__c),
        PROJECT_PARTY_ID: if(finance.SPM_ExternalID__c != null) finance.SPM_ExternalID__c else null,
        EVENT_TYPE: if(finance.SPM_ExternalID__c != null) 'UPDATE' else 'CREATE',
        SPM_PROJ_INTERFACE_ID: workforce.event.EventUuid,
        SPM_PROJ_FIN_RECORD_ID: finance.Id
    } ++ dataEmail(finance))
    fun subtask(task) = task map ((top, insOx) -> {
        PROJECT_NUMBER: federation(top.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, top.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, top.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c ),
        SPM_TASK_REFERENCE: top.SPM_TaskNumber__c,
        SPM_PARENT_TASK_REFERENCE: top.ampi__Parent_Activity__r.SPM_TaskNumber__c,
        TASK_NUMBER: top.SPM_TaskNumber__c,
        //TASK_NAME: names(top.Name, 20),
        TASK_NAME: names(top.Name, 15),
        TASK_DESCRIPTION: names(top.ampi__Description__c, 200),
        TASK_START_DATE: date(top.ampi__Planned_Start_Date__c),
        TASK_COMPLETION_DATE: date(top.ampi__Planned_End_Date__c),
        LONG_TASK_NAME: top.Name,
        TASK_MANAGER_PERSON_EMAIL: lower(top.SPM_ResponsibleOfficer__r.FederationIdentifier),
        BIENNIUM: top.SPM_PBCycle__r.SPM_TimePeriod__r.Name,
        SCHEDULED_START_DATE: top.ampi__Planned_Start_Date__c,
        SCHEDULED_FINISH_DATE: top.ampi__Planned_End_Date__c,
        DISPLAY_SEQUENCE: top.SPM_TaskNumber__c,
        CARRYING_OUT_ORGANIZATION_ID: (owns(top.SPM_OwningOrgUnit__r.External_ID__c) as Number) default '',
        EVENT_TYPE: funcs(workforce.payload.SPM_EventType__c),
        SPM_PROJ_INTERFACE_ID: workforce.event.EventUuid,
        TASK_ID: null,
        SPM_TASK_RECORD_ID: top.Id,
        TOP_TASK_ID: null,
        SPM_SEGMENT: top.Planned_Costs__r[0].SPM_Segment__r.Name,
        SPM_OUTPUT: top.Planned_Costs__r[0].SPM_ResultOutput__c,
        SPM_BUDGET_CENTER: top.Planned_Costs__r[0].SPM_OrgUnit__r.CEM_Abbreviation__c
    } ++ dataEmail(top))
    fun planned(cost) = cost map ((plans, insRs) -> {
        TASK_NUMBER: if(workforce.payload.SPM_EventType__c == 'Workforce_New') 
            [plans.SPM_PlanningElement__r.Name default '', plans.SPM_ResultOutput__c default ''] joinBy '-'
         else plans.SPM_PlanningElement__r.SPM_TaskNumber__c,
        TASK_START_DATE: date(federation(plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_StartDate__c, plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c, plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_StartDate__c)) default '',
        TASK_END_DATE: date(federation(plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_EndDate__c, plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodEndDate__c, plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_EndDate__c)) default '',
        PLANNED_COST_TYPE: plans.SPM_Type__c match {
            case 'Activity' -> 'Activities' case 'HR' -> 'Staff Costs' else -> ''
        },
        PLANNED_COST_AMOUNT: (plans.SPM_AmountPlanned__c as Number) default '',
        PROJECT_NUMBER: federation( plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, plans.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
        COMMENTS: names(plans.SPM_Description__c,240),
        PC_LINE_ID: null,
        EVENT_TYPE: funcs(workforce.payload.SPM_EventType__c),
        SPM_PROJ_INTERFACE_ID: workforce.event.EventUuid,
        SPM_PC_RECORD_ID: plans.Id,
        LONG_TASK_NAME: if(workforce.payload.SPM_EventType__c == 'Workforce_New')
            taskName([plans.SPM_PlanningElement__r.Name default '', plans.SPM_OrgUnit__r.CEM_Abbreviation__c default '', plans.SPM_ResultOutput__c default '', plans.SPM_Segment__r.Name default ''])
        else null
    } ++ dataEmail(plans))
    fun funding(award) = award map ((comment, inxRs) -> {
        PROJECT_NUMBER: federation( comment.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, comment.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, comment.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
        AWARD_NUMBER: comment.SPM_Award__r.CEM_AwardNumber__c,
        INSTALLMENT_ID: (comment.SPM_FundingAwardDistribution__r.CEM_Instalment__r.External_ID__c as Number) default '',
        TASK_NUMBER: comment.SPM_PlannedCost__r.SPM_PlanningElement__r.SPM_TaskNumber__c,
        SPM_PC_RECORD_ID: comment.SPM_PlannedCost__r.Id,
        AWARD_BUDGET_AMOUNT: (comment.SPM_FundingAmount__c as Number) default '',
        BIENNIUM: comment.SPM_BudgetCycle__c,
        COMMENTS: names(comment.SPM_ChangeComment__c,240),
        FS_LINE_ID: null,
        EVENT_TYPE: function(workforce.payload.SPM_EventType__c),
        SPM_PROJ_INTERFACE_ID: workforce.event.EventUuid,
        SPM_FS_RECORD_ID: comment.Id
    } ++ dataEmail(comment))
    fun source(charge) = charge map ((task, inxMs) -> {
        BIENNIUM: task.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
        PROJECT_NUMBER: federation(task.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, task.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, task.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
        TASK_NUMBER: [task.SPM_PlanningElementName__c default '', task.SPM_PlannedCost__r.SPM_ResultOutput__c default ''] joinBy '-',
        PROPOSED_AWARD_NUMBER: task.SPM_Award__r.CEM_AwardNumber__c,
        ACTUAL_AWARD_NUMBER: task.SPM_Award__r.CEM_AwardNumber__c,
        AWARD_NUMBER: task.SPM_Award__r.CEM_AwardNumber__c,
        INSTALLMENT_ID: (task.SPM_FundingAwardDistribution__r.CEM_Instalment__r.External_ID__c as Number) default '',
        SPM_PC_RECORD_ID: task.SPM_PlannedCost__r.Id,
        PLAN_T_A_MAPPING_START_DATE: date(task.SPM_FundingStartDate__c) default '',
        PLAN_T_A_MAPPING_END_DATE: date(task.SPM_FundingEndDate__c) default '',
        PLAN_T_A_MAPPING_COSTED_AMT: (task.SPM_FundingAmount__c as Number) default '',
        AWARD_BUDGET_AMOUNT: (task.SPM_FundingAmount__c as Number) default '',
        DISTRIBUTION_PERCENTAGE: (task.SPM_FundingPercentage__c as Number) default '',
		PLAN_ORGANIZATION_ID: (owns(task.SPM_FundingAwardDistribution__r.CEM_BudgetCentre__r.External_ID__c) as Number) default '',
        FS_LINE_ID: null,
        EVENT_TYPE: function(workforce.payload.SPM_EventType__c),
        SPM_PROJ_INTERFACE_ID: workforce.event.EventUuid,
        SPM_FS_RECORD_ID: task.Id,
        LONG_TASK_NAME: if(workforce.payload.SPM_EventType__c == 'Workforce_New') 
            taskName([task.SPM_PlanningElementName__c default '', task.SPM_PlannedCost__r.SPM_OrgUnit__r.CEM_Abbreviation__c default '', task.SPM_PlannedCost__r.SPM_ResultOutput__c default '', task.SPM_PlannedCost__r.SPM_Segment__r.Name default ''])
        else null
    } ++ dataEmail(task))
    fun position(element) = flatten(element map (header, insNs) -> 
        header.Planned_Costs__r map ((costs, indOn) -> {
            PROJECT_NUMBER:federation(header.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, header.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, header.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
            SPM_TASK_REFERENCE: header.Name,
            SPM_PARENT_TASK_REFERENCE: header.Name,
            TASK_NUMBER: [header.Name default '', costs.SPM_ResultOutput__c default ''] joinBy '-',
            TASK_NAME: [header.Name default '', costs.SPM_ResultOutput__c default ''] joinBy '-',
            TASK_DESCRIPTION: [header.Name default '', costs.SPM_ResultOutput__c default ''] joinBy '-',
            TASK_START_DATE: date(header.ampi__Planned_Start_Date__c),
            TASK_COMPLETION_DATE: date(header.ampi__Planned_End_Date__c),
            LONG_TASK_NAME: [header.Name default '', costs.SPM_OrgUnit__r.CEM_Abbreviation__c default '', costs.SPM_ResultOutput__c default '', costs.SPM_Segment__r.Name default ''] joinBy '-',
            TASK_MANAGER_PERSON_EMAIL: lower(header.ampi__Implementation_Plan__r.SPM_ResponsibleOfficer__r.FederationIdentifier),
            SCHEDULED_START_DATE: date(header.ampi__Planned_Start_Date__c),
            SCHEDULED_FINISH_DATE: date(header.ampi__Planned_End_Date__c),
            DISPLAY_SEQUENCE: null,
			CARRYING_OUT_ORGANIZATION_ID: (owns(header.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.External_ID__c) as Number) default '',
            TASK_ID: null,
            TOP_TASK_ID: null,
            SPM_SEGMENT: costs.SPM_Segment__r.Name,
            SPM_OUTPUT: costs.SPM_ResultOutput__c,
            SPM_BUDGET_CENTER: costs.SPM_OrgUnit__r.CEM_Abbreviation__c,
            BIENNIUM: header.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
            PLAN_POS_NUMBER: header.Name,
            PLAN_PROP_POS_TITLE: names(trim((header.SPM_Role__r.Name splitBy "-")[0]),60),
            PLAN_PROP_POS_ORG: (owns(header.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.External_ID__c) as Number) default '',
            PLAN_PROP_POS_TEAM: (owns(header.SPM_OrgUnit__r.External_ID__c) as Number) default '',
            PLAN_PROP_POS_GRADE: header.SPM_Grade__c,
            PLAN_PROP_POS_COST_ST_DATE: date(header.ampi__Planned_Start_Date__c) default '',
            PLAN_PROP_POS_COST_ED_DATE: date(header.ampi__Planned_End_Date__c) default '',
            PLAN_PROP_POS_DUTY_STATION: header.SPM_Duty_Station__r.Name,
            PLAN_PROP_POS_FTE: ((header.SPM_FTE__c replace "%" with "") as Number) default null,
            PLAN_PROP_POS_STANDARD_COST: (header.SPM_DayRate__c as Number) default null,
            PLAN_PROP_POS_PLANNED_COST: (header.SPM_DayRate__c as Number) default null,
            PLAN_POS_PLANNING_STATUS: header.SPM_PositionPlanningElementStatus__c,
            PLAN_PROP_POS_PLANNING_NOTES: names(header.SPM_Comments__c,250),
            POSITION_STATUS: grades(header.SPM_PositionStatus__c),
            PARENT_POSITION_NUMBER: header.SPM_Manager1__r.Name,
            OWNING_PROJECT_ID: if (header.SPM_ContractType__c == 'Staff contract (fixed-term appointment)') 1 else 2,
            ABOLISH_FLAG: if(header.SPM_PositionStatus__c == 'Closed') 'Y' else null, 
            PLAN_IMPLEMENTATION_DATE: date(header.SPM_EffectiveDate__c)  default '',
            PLAN_FUNC_DURATION_MONTHS: null,
            STAFF_EFF_FTE: ((header.SPM_FTE__c replace "%" with "") as Number) default null,
            EVENT_TYPE: function(workforce.payload.SPM_EventType__c),
            SPM_PROJ_INTERFACE_ID: workforce.event.EventUuid,
            POSITION_PLAN_LINE_ID: null,
            SPM_TASK_RECORD_ID: header.Id
    } ++ dataEmail(header)))
    ---
    target match {
        case 'project' -> project(owning) case 'subtask' -> subtask(owning)
        case 'planforce' -> planforce(owning) case 'position' -> position(owning)
        case 'manager' -> manager(owning) case 'planned' -> planned(owning) 
        case 'financial' -> approver(owning)
        case 'projectfin' -> approver(owning) map (refs, ins) -> refs update {
            case .EVENT_TYPE -> funcs(workforce.payload.SPM_EventType__c)
        }
        case 'funding' -> funding(owning) case 'source' -> source(owning) 
        else -> ''
}})
fun notificationStruct(stage, address, level) = level match {
    case 'multiple' -> if(namesOf(stage) contains upper(address)) 
    	valuesOf(stage[upper(address)]) joinBy (';') splitBy(';') else ""
    case 'identifier' -> (stage[upper(address)].ToAddressSpm) splitBy(';')
    else -> ''
}
fun spmPePlanApprovalStr(target, pePlan, approval) = ( do {
    fun objective(number, workplan, reference) = if(number == null) workplan else reference
    fun timing(time) = (time as LocalDateTime) as String {format: "dd-MMM-yyyy HH:mm:ss"}
    /*fun namesOfs(substr, oct) = if(substr != null and sizeOf(substr) > oct) 
        substring(substr, 0, oct) else substr*/
	/*fun namesOfs(substr, oct) = 
    do {
        var clean = if (substr != null)
                        substr replace /(\r\n|\n)/ with ""
                    else
                        null
        ---
        if (clean != null and sizeOf(clean) > oct)
            substring(clean, 0, oct)
        else
            clean
    }*/
	fun namesOfs(substr, oct) = 
	    if (substr == null)
            null
        else
            do {
			var maxBytes = oct
			var original = substr replace /(\r\n|\n)/ with ""
			var utf8Bytes = original as Binary { encoding: "UTF-8" }
	        ---
	        if (sizeOf(utf8Bytes) > maxBytes)
	            ((utf8Bytes[0 to maxBytes - 1]) as String {encoding: "UTF-8"}) replace "\uFFFD" with ""
	        else
	            original
	}
	fun replaceemailendingOfs(email, findText, replaceBy) =
    	if (email == null)
        	null
    	else if (email endsWith findText)
	        (email replace findText with replaceBy)
	    else email
	fun offset(dates) = (dates as Date) as String {format: "dd-MMM-yyyy"}
    fun emailInfo(time) = {
        LAST_UPDATE_DATE: timing(time.LastModifiedDate) default '',
        //LAST_UPDATED_BY_EMAIL: time.LastModifiedBy.Email,
        LAST_UPDATED_BY_EMAIL: replaceemailendingOfs(time.LastModifiedBy.Email, '@unitaid.who.int', '@who.int'),
        //CREATED_BY_EMAIL: time.CreatedBy.Email,
        //CREATED_BY_EMAIL: replaceemailendingOfs(time.CreatedBy.Email, '@unitaid.who.int', '@who.int'),
        CREATED_BY_EMAIL: replaceemailendingOfs(replaceemailendingOfs(time.CreatedBy.Email,'sfdeploymentteam@who.int',time.LastModifiedBy.Email), '@unitaid.who.int', '@who.int'),
        CREATION_DATE: timing(time.CreatedDate) default '' }
    fun grade(grade) = grade match {
        case 'New' -> 'N' case 'Filled' -> 'O' case 'Open' -> 'V' case 'Occupied' -> 'O' case 'Vacant' -> 'V' case 'Closed' -> 'V'
        else -> '' }
    fun taskLong(refs: Array) = refs filter ((rfs) -> rfs != '') joinBy '-'
    fun external(impl) = if(impl contains('CEM_INT_')) substringAfter(impl, 'CEM_INT_') else impl
    fun task(plan) = plan map ((subtask, inxOf) -> {
        PROJECT_NUMBER: objective(subtask.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, subtask.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, subtask.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
        SPM_TASK_REFERENCE: subtask.SPM_TaskNumber__c,
        SPM_PARENT_TASK_REFERENCE: subtask.ampi__Parent_Activity__r.SPM_TaskNumber__c,
        TASK_NUMBER: subtask.SPM_TaskNumber__c,
        //TASK_NAME: namesOfs(subtask.Name, 20),
        TASK_NAME: namesOfs(subtask.Name, 15),
        TASK_DESCRIPTION: namesOfs(subtask.ampi__Description__c, 200),
        TASK_START_DATE: offset(subtask.ampi__Planned_Start_Date__c) default '',
        TASK_COMPLETION_DATE: offset(subtask.ampi__Planned_End_Date__c) default '',
        LONG_TASK_NAME: subtask.Name,
        BIENNIUM: subtask.SPM_PBCycle__r.SPM_TimePeriod__r.Name,
        TASK_MANAGER_PERSON_EMAIL: lower(subtask.SPM_ResponsibleOfficer__r.FederationIdentifier default ''),
        SCHEDULED_START_DATE: offset(subtask.ampi__Planned_Start_Date__c) default '',
        SCHEDULED_FINISH_DATE: offset(subtask.ampi__Planned_End_Date__c) default '',
        DISPLAY_SEQUENCE: subtask.SPM_TaskNumber__c,
        CARRYING_OUT_ORGANIZATION_ID: (external(subtask.SPM_OwningOrgUnit__r.External_ID__c) as Number) default '',
        EVENT_TYPE: if(subtask.SPM_ExternalID__c != null) 'UPDATE' else 'CREATE',
        SPM_PROJ_INTERFACE_ID: pePlan.event.EventUuid,
        SPM_TASK_RECORD_ID: subtask.Id,
        TASK_ID:  if (subtask.SPM_ExternalID__c != null) subtask.SPM_ExternalID__c else null, TOP_TASK_ID: null,
        SPM_SEGMENT: subtask.Planned_Costs__r[0].SPM_Segment__r.Name,
        SPM_OUTPUT: subtask.Planned_Costs__r[0].SPM_ResultOutput__c,
        SPM_BUDGET_CENTER: subtask.Planned_Costs__r[0].SPM_OrgUnit__r.CEM_Abbreviation__c
    } ++ emailInfo(subtask))
    fun planned(cost) = cost map ((plan, insOf) -> {
        TASK_NUMBER: if(plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c != null) 
            [plan.SPM_PlanningElement__r.Name default '', plan.SPM_ResultOutput__c default ''] joinBy '-'
         else plan.SPM_PlanningElement__r.SPM_TaskNumber__c,
        TASK_START_DATE: offset(objective(plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_StartDate__c, plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c, plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_StartDate__c)) default '',
        TASK_END_DATE: offset(objective(plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_EndDate__c, plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodEndDate__c, plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_EndDate__c)) default '',
        PLANNED_COST_TYPE: plan.SPM_Type__c match {
            case 'Activity' -> 'Activities' case 'HR' -> 'Staff Costs' else -> ''
        },
        PLANNED_COST_AMOUNT: (plan.SPM_AmountPlanned__c as Number) default null,
        PROJECT_NUMBER: objective(plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c , plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
        COMMENTS: namesOfs(plan.SPM_Description__c, 240),
        PC_LINE_ID: if (plan.SPM_ExternalID__c != null) plan.SPM_ExternalID__c else null,
        EVENT_TYPE: if(plan.SPM_ExternalID__c != null) 'UPDATE' else 'CREATE',
        SPM_PROJ_INTERFACE_ID: pePlan.event.EventUuid,
        SPM_PC_RECORD_ID: plan.Id,
        LONG_TASK_NAME: if(plan.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c != null) 
            taskLong([plan.SPM_PlanningElement__r.Name default '', plan.SPM_OrgUnit__r.CEM_Abbreviation__c default '', plan.SPM_ResultOutput__c default '', plan.SPM_Segment__r.Name default ''])
        else null
    } ++ emailInfo(plan))
    fun position(elems) = flatten(elems map (header, inxOf) -> 
        header.Planned_Costs__r map ((defs, indOn) -> {
            PROJECT_NUMBER:objective(header.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, header.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, header.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
            SPM_TASK_REFERENCE: header.Name,
            SPM_PARENT_TASK_REFERENCE: header.Name,
            TASK_NUMBER: [header.Name default '', defs.SPM_ResultOutput__c default ''] joinBy '-',
            TASK_NAME: [header.Name default '', defs.SPM_ResultOutput__c default ''] joinBy '-',
            TASK_DESCRIPTION: [header.Name default '', defs.SPM_ResultOutput__c default ''] joinBy '-',
            TASK_START_DATE: offset(header.ampi__Planned_Start_Date__c) default '',
            TASK_COMPLETION_DATE: offset(header.ampi__Planned_End_Date__c),
            LONG_TASK_NAME: [header.Name default '', defs.SPM_OrgUnit__r.CEM_Abbreviation__c default '', defs.SPM_ResultOutput__c default '', defs.SPM_Segment__r.Name default ''] joinBy '-',
            TASK_MANAGER_PERSON_EMAIL: lower(header.ampi__Implementation_Plan__r.SPM_ResponsibleOfficer__r.FederationIdentifier default ''),
            SCHEDULED_START_DATE: offset(header.ampi__Planned_Start_Date__c),
            SCHEDULED_FINISH_DATE: offset(header.ampi__Planned_End_Date__c),
            DISPLAY_SEQUENCE: null,
            CARRYING_OUT_ORGANIZATION_ID: (external(header.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.External_ID__c) as Number) default '',
            TASK_ID: if (header.SPM_WD_WorkplanTask_ID__c != null) header.SPM_WD_WorkplanTask_ID__c else null, 
            TOP_TASK_ID: null,
            SPM_SEGMENT: defs.SPM_Segment__r.Name,
            SPM_OUTPUT: defs.SPM_ResultOutput__c,
            SPM_BUDGET_CENTER: defs.SPM_OrgUnit__r.CEM_Abbreviation__c,
            BIENNIUM: header.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
            PLAN_POS_NUMBER: header.Name,
            PLAN_PROP_POS_TITLE: namesOfs(trim((header.SPM_Role__r.Name splitBy "-")[0]),60),
            PLAN_PROP_POS_ORG: (external(header.ampi__Implementation_Plan__r.SPM_OwningOrgUnit__r.External_ID__c) as Number) default '',
            PLAN_PROP_POS_TEAM: (external(header.SPM_OrgUnit__r.External_ID__c) as Number) default '',
            PLAN_PROP_POS_GRADE: header.SPM_Grade__c,
            PLAN_PROP_POS_COST_ST_DATE: offset(header.ampi__Planned_Start_Date__c) default '',
            PLAN_PROP_POS_COST_ED_DATE: offset(header.ampi__Planned_End_Date__c) default '',
            PLAN_PROP_POS_DUTY_STATION: header.SPM_Duty_Station__r.Name,
        	PLAN_PROP_POS_FTE: ((header.SPM_FTE__c replace "%" with "") as Number) default null,
            PLAN_PROP_POS_STANDARD_COST: (header.SPM_DayRate__c as Number) default null,
            PLAN_PROP_POS_PLANNED_COST: (header.SPM_DayRate__c as Number) default null,
            PLAN_POS_PLANNING_STATUS: header.SPM_PositionPlanningElementStatus__c,
            PLAN_PROP_POS_PLANNING_NOTES: namesOfs(header.SPM_Comments__c,250),
            POSITION_STATUS: grade(header.SPM_PositionStatus__c),
            PARENT_POSITION_NUMBER: header.SPM_Manager1__r.Name,
            OWNING_PROJECT_ID: if (header.SPM_ContractType__c == 'Staff contract (fixed-term appointment)') 1 else 2,
            ABOLISH_FLAG: if(header.SPM_PositionStatus__c == 'Closed') 'Y' else null, 
            PLAN_IMPLEMENTATION_DATE: offset(header.SPM_EffectiveDate__c)  default '',
            PLAN_FUNC_DURATION_MONTHS: null,
            STAFF_EFF_FTE: ((header.SPM_FTE__c replace "%" with "") as Number) default null,
            EVENT_TYPE: if(header.SPM_ExternalID__c != null and defs.SPM_ExternalID__c != null) 'UPDATE' else 'CREATE',
            SPM_PROJ_INTERFACE_ID: pePlan.event.EventUuid,
            SPM_PC_RECORD_ID: header.Id,
            POSITION_PLAN_LINE_ID: if (header.SPM_ExternalID__c != null) header.SPM_ExternalID__c else null,
            SPM_TASK_RECORD_ID: header.Id
        } ++ emailInfo(header)))
    fun funding(position) = position map ((source, inx) -> {
        PROJECT_NUMBER: objective( source.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, source.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, source.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
        AWARD_NUMBER: source.SPM_Award__r.CEM_AwardNumber__c,
        TASK_NUMBER: source.SPM_PlannedCost__r.SPM_PlanningElement__r.SPM_TaskNumber__c,
        INSTALLMENT_ID: (source.SPM_FundingAwardDistribution__r.CEM_Instalment__r.External_ID__c as Number) default '',
        SPM_PC_RECORD_ID: source.SPM_PlannedCost__r.Id,
        AWARD_BUDGET_AMOUNT: (source.SPM_FundingAmount__c as Number) default '',
        BIENNIUM: source.SPM_BudgetCycle__c,
        COMMENTS: namesOfs(source.SPM_ChangeComment__c,240),
        FS_LINE_ID: if (source.SPM_ExternalID__c != null) source.SPM_ExternalID__c else null,
        EVENT_TYPE: if(source.SPM_ExternalID__c != null) 'UPDATE' else 'CREATE',
        SPM_PROJ_INTERFACE_ID: pePlan.event.EventUuid,
        SPM_FS_RECORD_ID: source.Id
    } ++ emailInfo(source))
    fun source(sync) = sync map ((funds, intOf) -> {
        BIENNIUM: funds.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodName__c,
        PROJECT_NUMBER: objective(funds.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c, funds.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c, funds.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c),
        TASK_NUMBER: [funds.SPM_PlanningElementName__c default '', funds.SPM_PlannedCost__r.SPM_ResultOutput__c default ''] joinBy '-',
        PROPOSED_AWARD_NUMBER: funds.SPM_Award__r.CEM_AwardNumber__c,
        ACTUAL_AWARD_NUMBER: funds.SPM_Award__r.CEM_AwardNumber__c,
        AWARD_NUMBER: funds.SPM_Award__r.CEM_AwardNumber__c,
        INSTALLMENT_ID: (funds.SPM_FundingAwardDistribution__r.CEM_Instalment__r.External_ID__c as Number) default '',
        SPM_PC_RECORD_ID: funds.SPM_PlannedCost__r.Id,
        PLAN_T_A_MAPPING_START_DATE: offset(funds.SPM_FundingStartDate__c) default '',
        PLAN_T_A_MAPPING_END_DATE: offset(funds.SPM_FundingEndDate__c) default '',
        PLAN_T_A_MAPPING_COSTED_AMT: (funds.SPM_FundingAmount__c as Number) default '',
        AWARD_BUDGET_AMOUNT: (funds.SPM_FundingAmount__c as Number) default '',
        DISTRIBUTION_PERCENTAGE: (funds.SPM_FundingPercentage__c as Number) default '',
		PLAN_ORGANIZATION_ID: (external(funds.SPM_FundingAwardDistribution__r.CEM_BudgetCentre__r.External_ID__c) as Number) default '',
		EVENT_TYPE: if(funds.SPM_ExternalID__c != null) 'UPDATE' else 'CREATE',
        SPM_PROJ_INTERFACE_ID: pePlan.event.EventUuid,
        FS_LINE_ID: if (funds.SPM_ExternalID__c != null) funds.SPM_ExternalID__c else null,
        SPM_FS_RECORD_ID: funds.Id,
        LONG_TASK_NAME: taskLong([funds.SPM_PlanningElementName__c default '', funds.SPM_PlannedCost__r.SPM_OrgUnit__r.CEM_Abbreviation__c default '', funds.SPM_PlannedCost__r.SPM_ResultOutput__c default '', funds.SPM_PlannedCost__r.SPM_Segment__r.Name default ''])
    } ++ emailInfo(funds)) 
     ---
    target match {
        case 'task' -> task(approval) case 'planned' -> planned(approval)
        case 'position' -> position(approval) case 'funding' -> funding(approval)
        case 'source' -> source(approval) else -> ''
}})
fun referenceQueryBatch(refId, event, ident) = ( do {
    var role = event.data.event.EventUuid
    ---
    if (refId != null) {
    	data: refId map ((inter, inx) -> {
            intId: ident,
            batchId: role, transactionName: inter
    })} 
    else null
})
