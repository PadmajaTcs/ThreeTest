%dw 2.0
output application/json

var PREFIX = payload."Report_Entry"
---

PREFIX map 
	{
	  "contacts": {
		//"emailAddress": "TO-DO",
		//"phoneNum": "TO-DO"
	  },
	  "contractualInfo": {
		//"appointmentType": "TO-DO",
		//"assignmentId": "TO-DO",
		//"contractStartDate": "TO-DO",
		//"contractEndDate": "TO-DO",
		//"country":  "TO-DO",
		//"countryCode":  "TO-DO",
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
		//"staffNumber":  "TO-DO"
	  },
	  "manager": {
		//"emailAddress": "TO-DO",
		//"firstName": "TO-DO",
		//"fullName":  "TO-DO",
		//"lastName": "TO-DO",
		//"personId": "TO-DO",
		},
	  "name": {
		//"titleId": "TO-DO",
		//"title": "TO-DO",
		"firstName": $.first_name,
		//"middleNames": "TO-DO",
		"lastName": $.last_name,
		"fullName": $.full_name
	  },
	  "orgBudget": {
		//"id": "TO-DO",
		//"level": "TO-DO",
		//"name": "TO-DO",
		//"type": "TO-DO"
	  },
	  "orgDepartment": {
		"id": "TO-DO",
		//"level": "TO-DO",
		//"name": "TO-DO"
	  },
	  "orgPositionUnit": {
		//"id": "TO-DO",
		//"level": "TO-DO",
		//"name": "TO-DO"
	  },
	  "personId": $.person_id,
	  //"personType": "TO-DO",
	  "position": {
		//"id": "TO-DO",
		//"name": "TO-DO",
		//"title": "TO-DO"
	  },
	  //"state": "TO-DO"
	}