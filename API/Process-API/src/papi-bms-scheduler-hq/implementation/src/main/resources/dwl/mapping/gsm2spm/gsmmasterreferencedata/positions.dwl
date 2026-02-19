%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceCommons
---
{
	SPM_ExternalID__c: 					payload.POSITION_PLAN_LINE_ID as String default null,
	SPM_PostionNumber__c:				payload.POSITION_NUMBER as String default null,
	SPM_TeamUnit1__c: 					normalizeSpmStringValue(payload.PLAN_PROP_POS_TEAM), 			//Lookup - Account
	SPM_Role__c: 						normalizeSpmStringValue(payload.PLAN_PROP_POS_TITLE),			//Lookup - Role
	SPM_Manager1__c: 					payload.PARENT_POSITION_ID, 									//Lookup - Position
	SPM_Grade__c: 						payload.GRADE_NAME,
	SPM_DutyStation__c: 				normalizeSpmStringValue(payload.PLAN_PROP_POS_DUTY_STATION),	//Lookup - Duty Station Name
	SPM_FTE__c: 						payload.PLAN_PROP_POS_FTE as String ++ '%',
	SPM_Description__c: 				payload.PLAN_PROP_POS_PLANNING_NOTES,
	SPM_Status__c:
		if(payload.ABOLISH_FLAG == 'Y')
			"Abolish"
		else(
		    payload.POSITION_STATUS match {
		        case literalMatch: "New" ->  " N"
		        case literalMatch: "Vacant" -> "V"
		        case literalMatch: "Occupied" -> "O"
		        case literalMatch: "Discontinue" -> "Discontinue"
		        else -> "Freeze"}
		),
	SPM_PlanPositionNature__c: 			payload.PLAN_PROP_POS_NATURE,
	SPM_PlanFunctionDurationMonths__c: 	payload.PLAN_FUNC_DURATION_MONTHS,
	SPM_PostionDurationMonths__c:		payload.PLAN_PROP_POS_DURATION_MONTHS,
	SPM_PlanPositionCostStartDate__c:	payload.PLAN_PROP_POS_COST_ST_DATE,
	SPM_PlanImplementationDate__c:		payload.PLAN_IMPLEMENTATION_DATE,
	SPM_OwningProjectId__c:				payload.OWNING_PJM_PROJECT_ID, //Lookup ampi__Implementation_Plan__c
	SPM_DayRate__c:						payload.DAY_RATE,
	SPM_InService__c:					payload.IN_SERVICE_FLAG == 'Y'
}