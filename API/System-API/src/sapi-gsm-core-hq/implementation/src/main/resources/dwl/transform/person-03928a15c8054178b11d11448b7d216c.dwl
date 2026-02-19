%dw 2.0

import * from dwl::transform::PersonFunctions
output application/json
/*
 * 20230412 - Jerome Carton - 03928a15c8054178b11d11448b7d216c - BMS-TestApp-CallAPI
 * 	Masked fields: All except few of them - this is for the application  BMS-TestApp-CallAPI

 */
---
payload map ( (entry, index) -> 
    entry mapObject (normalizeKeysAndValues($$, $) )
)
map ( (entry, index) -> 
    entry update {
        case .state! -> if (isBetweenDates(entry.effectiveStartDate ,entry.effectiveEndDate)) "Active" else "Inactive"
    } 
    //
    ++ {
        orgBudget: {
            id: "***",
            level: "***",
            name: "***",
            "type": "***"
        }
    } 
    ++ {
        orgPositionUnit: {
            id: "***",
            level: "***",
            name: "***",
        }
        orderBy ($$)
    }
    ++ {
        orgDepartment: {
            id: "***",
            level: "***",
            name: "***",
        }
        orderBy ($$)
    } 
    ++ {
        manager: {
            emailAddress: "***",
            firstName: entry.managerFirstName,
            fullName: entry.managerFullName,
            lastName: entry.managerLastName,
            personId: "***",
        }
    } 
    ++ {
        secondLevelmanager: {
            emailAddress: entry."2ndLevelManagerEmailAddress",            					 
            firstName: entry."2ndLevelManagerFirstName",
            fullName: entry."2ndLevelManagerFullName",
            lastName: entry."2ndLevelManagerLastName",
            personId: "***",
        }
    } 
    ++ {
        name: {
            titleId: entry.titleId,
            title: entry.title,
            firstName: entry.firstName,
            middleNames: entry.middleNames,
            lastName: entry.lastName,
            fullName: entry.fullName,
            dateOfBirth: "***",
            staffNumber: "***",
            retirementDate: "***",
            phoneNum: "***",
            emailAddress: "***",
            personType: "***",
            personId: "***",
        }
    }
    ++ {
        position: {
            id: "***",
            name: "***",
            title: "***",
        }
        orderBy ($$)
    }
    ++ {
        contractualInfo: {
            appointmentType: "***",
            assignmentId: "***",
            contractStartDate: "***",
            contractEndDate: "***",
            country: "***",
            countryCode: "***",
            dutyCode: "***",
            effectiveStartDate: "***",
            effectiveEndDate: "***",
            entryOnDutyUn: "***",
            entryOnDutyWho: "***",
            fte: "***",
            grade: "***",
            majorOffice: "***",
            nationality: "***",  
            nationalityCode: "***",          
            officialDutyStation: entry.officialDutyStation,
        	DutyStationInfo:
        	{
	            locationId: "***",
	            locationCode: "***",
	            locationAddressLine1: "***",
	            locationAddressLine2: "***",
	            locationAddressLine3: "***",
	            locationPostalCode: "***",
	            locationCity: entry.townOrCity,
	        }
        }
    }
    //
    filterObject (not (
        //orgBudget
        $$ ~= "organizationId" or 
        $$ ~= "orgName" or 
        $$ ~= "orgLevel" or 
        $$ ~= "orgType" or 
        //orgPositionUnit
        $$ ~= "orgUnitId" or 
        $$ ~= "orgUnitName" or 
        $$ ~= "orgUnitLevel" or 
        //orgDepartment
        $$ ~= "orgDeptId" or 
        $$ ~= "orgDeptName" or 
        $$ ~= "orgDeptLevel" or 
        //manager
        $$ ~= "managerEmailAddress" or
        $$ ~= "managerFirstName" or         
        $$ ~= "managerFullName" or
        $$ ~= "managerLastName" or         
        $$ ~= "managerPersonId" or
        //2nd level manager xxx
        $$ ~= "2ndLevelManagerEmailAddress" or
        $$ ~= "2ndLevelManagerFirstName" or
        $$ ~= "2ndLevelManagerFullName" or
        $$ ~= "2ndLevelManagerLastName" or
        $$ ~= "2ndLevelManagerPersonId" or
        //name
        $$ ~= "titleId" or 
        $$ ~= "title" or 
        $$ ~= "firstName" or 
        $$ ~= "middleNames" or 
        $$ ~= "lastName" or 
        $$ ~= "fullName" or 
        $$ ~= "personType" or 
        $$ ~= "personId" or 
        //position
        $$ ~= "positionId" or 
        $$ ~= "positionName" or 
        $$ ~= "positionTitle"or 
        //contacts
        $$ ~= "emailAddress" or 
        $$ ~= "phoneNum" or 
        //contractualInfo
        $$ ~= "appointmentType" or 
        $$ ~= "assignmentId" or 
        $$ ~= "contractStartDate" or 
        $$ ~= "contractEndDate" or 
        $$ ~= "country" or 
        $$ ~= "countryCode" or
        $$ ~= "dateOfBirth" or        
        $$ ~= "dutyCode" or 
        $$ ~= "effectiveStartDate" or 
        $$ ~= "effectiveEndDate" or 
        $$ ~= "entryOnDutyUn" or 
        $$ ~= "entryOnDutyWho" or 
        $$ ~= "fte" or 
        $$ ~= "grade" or 
        $$ ~= "majorOffice" or
        $$ ~= "nationality" or 
        $$ ~= "nationalityCode" or         
        $$ ~= "officialDutyStation" or 
        $$ ~= "retirementDate" or 
        $$ ~= "staffNumber" or       
        //Location
        $$ ~= "locationId" or 
        $$ ~= "locationCode" or
        $$ ~= "addressLine1" or
        $$ ~= "addressLine2" or
        $$ ~= "addressLine3" or
        $$ ~= "postalCode" or
        $$ ~= "townOrCity"       
    ))
    //
    orderBy ($$)
)