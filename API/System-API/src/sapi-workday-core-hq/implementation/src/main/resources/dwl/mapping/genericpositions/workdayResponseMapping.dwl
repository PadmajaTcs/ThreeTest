%dw 2.0
/*
 * 2024-08-12 Aurelia Cadar - changed mapping
 * 2024-09-20 Aurelia Cadar - Added additional info to the payload
 */
output application/json
ns wd urn:com.workday.report/CR_INT0129_Generic_Positions
var data =Mule::p('workday.genericpositions.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
---
{
	"records": sizeOf(payload.wd#Report_Data.*wd#Report_Entry.*Position_ID),
	"tenant": (result default[])[0],
	"duration": ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
	"data": if(payload.wd#Report_Data != null)
		payload.wd#Report_Data.*wd#Report_Entry map (value, index) ->
		 	{
				positionId : value.Position_ID,
				costCenterName: value.Cost_Center,
				costCenterID: value.Cost_Center_Ref_ID,
				region: value.Region,
				regionName: value.Region_Name,
				regionId: value.Region_Ref_ID,
				jobProfileName: value.Job_Profile,
				supervisoryOrgName: value.Supervisory_Organization_Name,
				typeOfPosition: value.Type_of_Position,
				dateTo: value.Position_Vacated_Date,
				availableForHire: value.Available_for_Hire,
				positionStatus: value.Staffing_Status,
				locationId: value.Location_ID,
				supervisoryOrgId: value.Sup_Org_Ref_ID,
				dateFrom: value.Availability_Date,
				fte: value.FTE,
				headcount: value.Headcount,
				compensationGrade: value.Default_Compensation_Grade,
				ccogCode: value.Job_Classifications,
				lastFunctionallyUpdated: value.Last_Updated,
				jobProfileDescription: value.Job_Description,
				secondLevelManagerName: value.Manager_Name,
				secondLevelManagerId: value.Manager_ID,
				matrixManagerName: value.Matrix_Manager_Name,
				matrixManagerId: value.Matrix_Manager_ID,
				supOrgManagerName: value.Sup_Manager_Name,
				supOrgManagerID: value.Sup_Manager_ID,
				jobProfileId : value.Job_Profile_ID,
		  		dutyStationName: value.Duty_Station,
		  		dutyStationId: value.Ds_Ref_ID,
		  		primaryIncumbentName: value.Worker_Name,
		  		primaryIncumbentId: value.Worker_ID,
		  		primaryIncumbentContractType: value.Employee_Contract_Type,
		  		workerType: value.Worker_Type,
		  		workerSubType: value.Position_Worker_Type
			} else []
	}