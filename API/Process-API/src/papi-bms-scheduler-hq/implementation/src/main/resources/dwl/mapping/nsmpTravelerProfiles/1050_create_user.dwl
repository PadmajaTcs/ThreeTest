'%dw 2.0
import * from dw::core::Strings
/*
 * 20250611 - jagath vasarla -  initial draft for INT-1050
 * 20250624 - jagath vasarla -  added reimbursementCurrency attribute
 * 20250624 - jagath vasarla -  fixed the Approved employeeNumber
 * 20250626 - jagath vasarla - updated ruleClass and custom14 logic
 * 20250626 - jagath vasarla - updated orgUnit1,orgUnit2 and custom21 logic
 * 20250703 - jagath vasarla - updated delegate attributes Object
 * 20250703 - abhishek sonavane - updated custom1 attribute
 * 20250704 - jagath vasarla - added default to delegate value
 * 20250721 - jagath vasarla - updated hasNoMiddleName attribute and title
 * 20250721 - jagath vasarla - updated orgUnit attribute
 * 20250829 - aurelia cadar - updated custom5 mapping
 * 20250904 - aurelia cadar - updated custom13 mapping
 * 20250922 - sai vanukuru - defaulted prefix values and travelCrsName with "" and removed travelNameRemark
 * 20251009 - sai vanukuru - added mapping for portrait sub unit
 * 20251105 - thanees - updated mapping for cost center, unit name
 */
var ruleClassName = p("Travel.int1050.ruleClass." ++ (if(vars.travelerDetails.travelerCapacity == "EB Chairman") "EBC." else if(["Other UN Staff", "EB Member or alternate", "SCRC/Representative/alternate"] contains vars.travelerDetails.travelerCapacity) "Other." else "Eco.") ++ (substring(vars.travelerDetails.costCenter,0,2) default "default")) default p("Travel.int1050.ruleClass.default")
var region = (p("Travel.int1050.region." ++ (vars.travelerDetails.region)) default null)
var custom5 = (vars.gsmVendors filter (elem) -> (elem.vendorId as String == vars.travelerDetails.whoSupplierID as String))[0].vendorTypeLookupCode default vars.travelerDetails.supplierType
var custom13 = custom5 match {
	case "EXTERNAL CONSULTANT" -> "Consultant"
	case "INDIVIDUAL SERVICE CONTRACTOR" -> "Consultant"
	case "JPO" -> "JPO"
	case "SSA" -> "SSA"
	case "STANDBY PARTNER" -> "Standby Partner"
	case "STANDBY PARTNER" -> "Standby Partner"
	case "WHO INTERN" -> "Intern"
	case "WHO VOLUNTEER" -> "UN Volunteer"
	case "NON STAFF MEETING PARTICIPANT" -> "Meeting Participant"
	else -> vars.travelerDetails.travelerCapacity
}
var orgUnit = (p("Travel.int" ++ vars.intId ++ ".entity." ++ (vars.travelerDetails.entity))) ++ (p("Travel.int" ++ vars.intId ++ ".region." ++ (vars.travelerDetails.region))) default ""
output application/json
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
    "userName": vars.travelerDetails.email default "",
    "active": if(vars.travelerDetails.wdIntegrationStatus == "Supplier Approved") true else false,
    "name": {
        "formatted": (vars.travelerDetails.title default "") ++ ". " ++ (vars.travelerDetails.firstName default "") ++ " " ++ (vars.travelerDetails.middleName default "") ++ " " ++ (upper((vars.travelerDetails.lastName) default "")),
        "legalName": (vars.travelerDetails.title default "") ++ ". " ++ (vars.travelerDetails.firstName default "") ++ " " ++ (vars.travelerDetails.middleName default "") ++ " " ++ (upper((vars.travelerDetails.lastName) default "")),
        "middleName": (vars.travelerDetails.middleName) default "",
        "familyName": (vars.travelerDetails.lastName) default "",
        "givenName": (vars.travelerDetails.firstName) default "",
        "honorificPrefix": vars.travelerDetails.title default ""
    },
    "emails": [
        {
            "value": vars.travelerDetails.email,
            "type": p("Travel.int1050.emailType")
        }
    ],
    "entitlements": ["Expense","Request","Travel"],
    "urn:ietf:params:scim:schemas:extension:enterprise:2.0:User": {
        "employeeNumber": vars.travelerDetails.whoSupplierID,
        "companyId": vars.companyId,
		"startDate": (now() - |P1D|) as String
    },
    "urn:ietf:params:scim:schemas:extension:spend:2.0:User": {
        "locale": p("Travel.int1050.locale"),
        "country": p("Travel.int1050.country"),
        "ledgerCode": p("Travel.int1050.ledgerCode"),
		"reimbursementCurrency": "USD",
        "cashAdvanceAccountCode": p("Travel.int1050.cashAdvanceAccountCode"),
        "customData": [
            {
                "id": "custom21", 
                "value": (p("Travel.int1050.employeeGroup." ++ (region)) default null) default ("WHO" ++ (region default "") ++ "EX")
            },
            {
                "id": "custom1",
                "value": ""
            },
            {
                "id": "custom5",
                "value": custom5
            },
            ({
                "id": "custom12",
                "value": vars.concurShortCode
            }) if(!isEmpty(vars.concurShortCode)),
            {
                "id": "custom13",
                "value": custom13
            },
            {
                "id": "custom14",
                "value": ruleClassName
            },
            {
                "id": "orgUnit1",
                "value": p("Travel.int1050.entity." ++ (vars.travelerDetails.entity)) default null
            },
            {
                "id": "orgUnit2", 
                "value": region 
            },
            {
                "id": "orgUnit3", 
                "value": (vars.travelerDetails.costCenter splitBy (" -"))[0]
            },
            {
                "id": "orgUnit4",
                "value": (vars.travelerDetails.unitName splitBy (" -"))[0]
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
    },	"urn:ietf:params:scim:schemas:extension:spend:2.0:Delegate": {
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
				"employeeNumber": vars.concurSupervisorResponse.Resources[0]."urn:ietf:params:scim:schemas:extension:enterprise:2.0:User".employeeNumber default "",
				"value": vars.concurSupervisorResponse.Resources[0].id default ""
				}
			}
		]
	},
    "urn:ietf:params:scim:schemas:extension:travel:2.0:User": {
                    "ruleClass": {
                        "name": ruleClassName           
                    },
                    "travelCrsName": "",
                    "name": {
                        "namePrefix": vars.travelerDetails.title default "",
                        "givenName": (vars.travelerDetails.firstName) default "",
                        "hasNoMiddleName": isEmpty(vars.travelerDetails.middleName),
                        "middleName": (vars.travelerDetails.middleName) default "",
                        "familyName": (vars.travelerDetails.lastName) default "",
                    },
					"orgUnit":  p("Travel.int1050.orgUnit." ++ substring(vars.travelerDetails.costCenter,0,2)) default ("WHO" ++ (substring(vars.travelerDetails.costCenter,0,2) default "")),
                    "gender": if(vars.travelerDetails.gender == "Male" or vars.travelerDetails.gender == "Female") vars.travelerDetails.gender else "",
                    "customFields": if(p("sapconcur.properties.portraitSubUnit." ++ orgUnit) == "skip" or p("sapconcur.properties.portraitSubUnit." ++ orgUnit) == null)([
                        {
                            "name": "Cost Center",
                            "value": (vars.travelerDetails.costCenter splitBy (" -"))[0]
                        },
                        {
                            "name": "Duty Station", 
                            "value": vars.travelerDetails.dutyStation default ""
                        },
                        {
                            "name": "Unit Name",
                            "value": (vars.travelerDetails.unitName splitBy (" -"))[0]
                        }])
						else ([
                        {
                            "name": "Cost Center",
                            "value": (vars.travelerDetails.costCenter splitBy (" -"))[0]
                        },
                        {
                            "name": "Duty Station", 
                            "value": vars.travelerDetails.dutyStation default ""
                        },
                        {
                            "name": "Unit Name",
                            "value": (vars.travelerDetails.unitName splitBy (" -"))[0]
                        },
                        {
                            "name": "Portrait Subunit Name",
                            "value": p("sapconcur.properties.portraitSubUnit." ++ orgUnit) 
                        }]),
                    "groups": []
                }
}'