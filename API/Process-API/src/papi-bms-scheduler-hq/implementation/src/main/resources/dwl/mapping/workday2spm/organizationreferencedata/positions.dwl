%dw 2.0
import * from dw::util::Coercions
output application/java
ns wd urn:com.workday.report/CR_INT0129_Generic_Positions
---
 	
 	{
		Name : payload.Position_ID,
  		//SPM_Role__c : payload.job_profile_id,
  		SPM_Role__c : null,
  		SPM_Grade__c: payload.Default_Compensation_Grade,
  		//SPM_DutyStation__c: payload.Duty_Station,
  		SPM_DutyStation__c: null,
  		SPM_FTE__c: payload.FTE__Staffing_Interface_,
  		SPM_DayRate__c: null,
  		SPM_Description__c: payload.Job_Profile,
  		SPM_ContractType__c: "Staff",
  		SPM_OwningProjectId__c: null,
  		SPM_PositionNumber__c: payload.Position_ID,
  		//SPM_OccupancyStatus__c: payload.Staffing_Status,
  		SPM_OccupancyStatus__c: null,
  		//SPM_Manager1__c: payload.Managers_Manager,
  		SPM_Manager1__c: null,
 		SPM_PrimaryIncumbant__c: "",
  		//SPM_SecondLevelSupervisor__c: payload.manager,
  		SPM_SecondLevelSupervisor__c: null,
  		SPM_TeamUnit1__c: payload.Supervisory_Organization,
  		SPM_ExternalID__c: payload.Position_ID
	}