%dw 2.0

import * from dwl::transform::PersonFunctions
output application/json
/*
 * 20230412 - Jerome Carton - Unknown application
 * 	Masked fields: ALL!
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
            name: "***"
        }
        orderBy ($$)
    }
    ++ {
        orgDepartment: {
            id: "***",
            level: "***",
            name: "***"
        }
        orderBy ($$)
    } 
    ++ {
        manager: {
            emailAddress: "***",
            firstName: "***",
            fullName: "***",
            lastName: "***",
            personId: "***"
        }
    } 
    ++ {
        secondLevelmanager: {
            emailAddress: "***",            					 
            firstName: "***",
            fullName: "***",
            lastName: "***",
            personId: "***"
        }
    } 
    ++ {
        name: {
            titleId: "***",
            title: "***",
            firstName: "***",
            middleNames: "***",
            lastName: "***",
            fullName: "***",
            dateOfBirth: "***",
            staffNumber: "***",
            retirementDate: "***",
            phoneNum: "***",
            emailAddress: "***",
            personType: "***",
            personId: "***"
        }
    }
    ++ {
        position: {
            id: "***",
            name: "***",
            title: "***"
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
            officialDutyStation: "***",
        	DutyStationInfo:
        	{
	            locationId: "***",
	            locationCode: "***",
	            locationAddressLine1: "***",
	            locationAddressLine2: "***",
	            locationAddressLine3: "***",
	            locationPostalCode: "***",
	            locationCity: "***"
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