%dw 2.0
output application/json

var PREFIX = payload.Get_Workers_Response.Response_Data
---

PREFIX.*Worker map 
	{
	  "contacts": {
		"emailAddress": $.Worker_Data.Personal_Data.Contact_Data.Email_Address_Data.Email_Address,
		"phoneNum": ($.Worker_Data.Personal_Data.Contact_Data filterObject ($.Usage_Data.Type_Data.Type_Reference[1] contains p('mappings.workerTypeFilter') )).Phone_Data.@E164_Formatted_Phone

	  },
	  "contractualInfo": {
		//"appointmentType": "TO-DO",
		//"assignmentId": "TO-DO",
		//"contractStartDate": "TO-DO",
		//"contractEndDate": "TO-DO",
		"country": ($.Worker_Data.Personal_Data.Contact_Data filterObject ($.Usage_Data.Type_Data.Type_Reference[1] contains p('mappings.workerTypeFilter') )).Address_Data.Country_Reference[2],
		"countryCode": ($.Worker_Data.Personal_Data.Contact_Data filterObject ($.Usage_Data.Type_Data.Type_Reference[1] contains p('mappings.workerTypeFilter') )).Address_Data.Country_Reference[3],
		//"dateOfBirth": "TO-DO",
		//"dutyCode": "TO-DO",
		//"effectiveStartDate": "TO-DO",
		//"effectiveEndDate": "TO-DO",
		//"entryOnDutyUn": "TO-DO",
		//"entryOnDutyWho": "TO-DO",
		//"fte": "TO-DO",
		//"grade": "TO-DO",
		//"majorOffice": "TO-DO",
		//"nationality": "TO-DO",
		//"nationalityCode": "TO-DO",
		//"officialDutyStation": "TO-DO",
		//"retirementDate": "TO-DO",
		"staffNumber": $.Worker_Data.Worker_ID
	  },
	  "manager": {
		//"emailAddress": "TO-DO",
		"firstName": ($.Worker_Data.Management_Chain_Data.Worker_Supervisory_Management_Chain_Data.Management_Chain_Data.Manager.Worker_Descriptor splitBy(/[,\/]/))[1],
		"fullName": $.Worker_Data.Management_Chain_Data.Worker_Supervisory_Management_Chain_Data.Management_Chain_Data.Manager.Worker_Descriptor,
		"lastName": ($.Worker_Data.Management_Chain_Data.Worker_Supervisory_Management_Chain_Data.Management_Chain_Data.Manager.Worker_Descriptor splitBy(/[,\/]/))[0],
		"personId": $.Worker_Data.Management_Chain_Data.Worker_Supervisory_Management_Chain_Data.Management_Chain_Data.Manager_Reference[1]
	  },
	  "name": {
		//"titleId": "TO-DO",
		//"title": "TO-DO",
		"firstName": $.Worker_Data.Personal_Data.Name_Data.Legal_Name_Data.Name_Detail_Data.First_Name,
		//"middleNames": "TO-DO",
		"lastName": $.Worker_Data.Personal_Data.Name_Data.Legal_Name_Data.Name_Detail_Data.Last_Name,
		"fullName": $.Worker_Data.Personal_Data.Name_Data.Legal_Name_Data.Name_Detail_Data.@Formatted_Name
	  },
	  "orgBudget": {
		//"id": "TO-DO",
		//"level": "TO-DO",
		//"name": "TO-DO",
		//"type": "TO-DO"
	  },
	  "orgDepartment": {
		"id": $.Worker_Data.Organization_Data.Worker_Organization_Data.Organization_Data.Organization_Code,
		//"level": "TO-DO",
		"name": $.Worker_Data.Organization_Data.Worker_Organization_Data.Organization_Data.Organization_Name
	  },
	  "orgPositionUnit": {
		//"id": "TO-DO",
		//"level": "TO-DO",
		//"name": "TO-DO"
	  },
	  "personId": $.Worker_Data.Worker_ID,
	  //"personType": "TO-DO",
	  "position": {
		//"id": "TO-DO",
		//"name": "TO-DO",
		//"title": "TO-DO"
	  },
	  //"state": "TO-DO"
	}