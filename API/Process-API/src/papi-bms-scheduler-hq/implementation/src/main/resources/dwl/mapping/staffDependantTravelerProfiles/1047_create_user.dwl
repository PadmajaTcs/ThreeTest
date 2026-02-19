'%dw 2.0
import * from dw::core::Strings
/*
 * 20250604 - jagath vasarla - initial draft for 1047
 * 20250620 - jagath vasarla - fixed hasNoMiddleName attribute and vendorID attribute to String
 * 20250624 - jagath vasarla - added reimbursementCurrency and fixed userName, employeeNumber and hasNoMiddleName attributes
 * 20250624 - jagath vasarla -  fixed the Approved employeeNumber
 * 20250703 - jagath vasarla - updated delegate attributes Object
 * 20250703 - abhishek sonavane - updated custom1 attribute
 * 20250922 - sai vanukuru - defaulted prefix values and travelCrsName with "" and removed travelNameRemark
 * 20251009 - sai vanukuru - added mapping for portrait sub unit
 * 20251013 - sai vanukuru - fixed single quote position
 */
output application/json
var orgUnit = vars.travelerDetails.orgUnit default ""
---
{
    "schemas": [
        "urn:ietf:params:scim:schemas:core:2.0:User",
        "urn:ietf:params:scim:schemas:extension:spend:2.0:User",
        "urn:ietf:params:scim:schemas:extension:spend:2.0:Delegate",
        "urn:ietf:params:scim:schemas:extension:spend:2.0:Role",
        "urn:ietf:params:scim:schemas:extension:spend:2.0:Approver",
        "urn:ietf:params:scim:schemas:extension:spend:2.0:ApproverLimit",
        "urn:ietf:params:scim:schemas:extension:travel:2.0:User"
    ],
    "userName": vars.travelerDetails.userName default "",
    "active": if(vars.travelerDetails.status == "ACTIVE") true else false,
    "name": {
        "formatted": (vars.travelerDetails.firstName default "") ++ " " ++ (vars.travelerDetails.middleName default "") ++ " " ++ (upper((vars.travelerDetails.lastName) default "")),
        "legalName": (vars.travelerDetails.firstName default "") ++ " " ++ (vars.travelerDetails.middleName default "") ++ " " ++ (upper((vars.travelerDetails.lastName) default "")),
        "middleName": (vars.travelerDetails.middleName) default "",
        "familyName": (vars.travelerDetails.lastName) default "",
        "givenName": (vars.travelerDetails.firstName) default "",
        "honorificPrefix": vars.travelerDetails.title default ""
    },
    "emails": [
        {
            "value": vars.travelerDetails.emailAddress,
            "type": "work"
        }
    ],
    "entitlements": [
        "Expense",
        "Request",
        "Travel"
    ],
    "urn:ietf:params:scim:schemas:extension:enterprise:2.0:User": {
        "employeeNumber": vars.travelerDetails.vendorId as String,
        "companyId": vars.companyID,
		"startDate": (now() - |P1D|) as String
    },
    "urn:ietf:params:scim:schemas:extension:spend:2.0:User": {
        "locale": "en-US",
        "country": "US",
        "ledgerCode": "DEFAULT",
		"reimbursementCurrency": "USD",
        "cashAdvanceAccountCode": "123456",
        "customData": [
            {
                "id": "custom21", 
                "value": vars.travelerDetails.costCenter,
            },
            {
                "id": "custom1",
                "value": "",
            },
            {
                "id": "custom5",
                "value": vars.travelerDetails.supplierClassification,
            },
            {
                "id": "custom12",
                "value": vars.travelerDetails.dutyStationCode,
            },
            {
                "id": "custom13",
                "value": "Recognized family member",
            },
            {
                "id": "custom14",
                "value": vars.travelerDetails.moTaOffice,
            },
            {
                "id": "orgUnit1",
                "value": vars.travelerDetails.orgUnit1,
            },
            {
                "id": "orgUnit2", 
                "value": vars.travelerDetails.orgUnit2,
            },
            {
                "id": "orgUnit3", 
                "value": vars.travelerDetails.orgUnit3,
            },
            {
                "id": "orgUnit4",
                "value": vars.travelerDetails.orgUnit4,
            }
        ]
    },
    "urn:ietf:params:scim:schemas:extension:spend:2.0:Role": {
        "roles": [
            {
                            "roleName": "TRAVEL_USER"
                        },
                        {
                            "roleName": "EXP_TRAVEL_AND_EXPENSE_USER"
                        },
            {
                "roleName": "REQ_USER"
            },
            {
                "roleName": "EXP_USER"
            },
            {
                "roleName": "EXP_APPROVER",
                "roleGroups": []
            },
            {
                "roleName": "REQ_APPROVER",
                "roleGroups": []
            }
        ]
    },
    "urn:ietf:params:scim:schemas:extension:spend:2.0:Approver": {
        "request": [
            {
                "approver": { 
                    "value": vars.concurSupervisorResponse.Resources.id[0] default "",
                    "employeeNumber": vars.concurSupervisorResponse.Resources."urn:ietf:params:scim:schemas:extension:enterprise:2.0:User".employeeNumber[0] default ""
                },
                "primary": true
            }
        ],
        "report": [
            {
                "approver": { 
                    "value": vars.concurSupervisorResponse.Resources.id[0] default "",
                    "employeeNumber": vars.concurSupervisorResponse.Resources."urn:ietf:params:scim:schemas:extension:enterprise:2.0:User".employeeNumber[0] default ""
                },
                "primary": true
            }
        ]
    },
	"urn:ietf:params:scim:schemas:extension:spend:2.0:Delegate": {
		"expense":[
			{
			"canApprove": false,
			"canPrepare": true,
			"canPrepareForApproval": true,
			"canReceiveApprovalEmail": true,
			"canReceiveEmail": true,
			"canSubmit": false,
			"canSubmitTravelRequest": true,
			"canUseBi": false,
			"canViewReceipt": true,
			"delegate": { 
				"employeeNumber": vars.concurStaffResponse.Resources[0]."urn:ietf:params:scim:schemas:extension:enterprise:2.0:User".employeeNumber default "",
				"value": vars.concurStaffResponse.Resources[0].id default ""
				}
			}
		]
	},
    "urn:ietf:params:scim:schemas:extension:travel:2.0:User": {
                    "ruleClass": {
                        "name": vars.travelerDetails.moTaOffice,
                    },
                    "travelCrsName": "",
                    "name": {
                        "namePrefix": vars.travelerDetails.title default "",
                        "givenName": (vars.travelerDetails.firstName) default "",
                        "hasNoMiddleName": if(vars.travelerDetails.isMiddleNameExists == "False") false else true,
                        "middleName": (vars.travelerDetails.middleName) default "",
                        "familyName": (vars.travelerDetails.lastName) default "",
                    },
					"orgUnit": vars.travelerDetails.orgUnit,
                    "gender": vars.travelerDetails.gender,
                    "customFields": if(p("sapconcur.properties.portraitSubUnit." ++ orgUnit) == "skip" or p("sapconcur.properties.portraitSubUnit." ++ orgUnit) == null)([
                        {
                            "name": "Cost Center",
                            "value": vars.travelerDetails.orgUnit3 
                        },
                        {
                            "name": "Duty Station", 
                            "value": vars.travelerDetails.dutyStationName
                        },
                        {
                            "name": "Unit Name",
                            "value": vars.travelerDetails.orgUnit4 
                        }])
						else ([
                        {
                            "name": "Cost Center",
                            "value": vars.travelerDetails.orgUnit3 
                        },
                        {
                            "name": "Duty Station", 
                            "value": vars.travelerDetails.dutyStationName
                        },
                        {
                            "name": "Unit Name",
                            "value": vars.travelerDetails.orgUnit4 
                        },
                        {
                            "name": "Portrait Subunit Name",
                            "value": p("sapconcur.properties.portraitSubUnit." ++ orgUnit) 
                        }]),
                    "groups": []
                }
}'