%dw 2.0

import * from dwl::transform::PersonFunctions
output application/json
/*
 * 20230412 - Jerome Carton - 2c9fe3dd81914ff6a46308ee5e747fe3 - Mulesoft-NTTDATA-TestApplication - https://eu1.anypoint.mulesoft.com/exchange/applications/712333/
 * 	Masked fields: dateOfBirth, retirementDate, appointmentType, grade, fte,personType, personId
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
            id: entry.organizationId,
            level: entry.orgLevel,
            name: entry.orgName,
            "type": entry.orgType
        }
    } 
    ++ {
        orgPositionUnit: {
            id: entry.orgDeptId,
            level: entry.orgDeptLevel,
            name: entry.orgDeptName,
        }
        orderBy ($$)
    }
    ++ {
        orgDepartment: {
            id: entry.orgUnitId,
            level: entry.orgUnitLevel,
            name: entry.orgUnitName,
        }
        orderBy ($$)
    } 
    ++ {
        manager: {
            emailAddress: entry.managerEmailAddress,
            firstName: entry.managerFirstName,
            fullName: entry.managerFullName,
            lastName: entry.managerLastName,
            personId: entry.managerPersonId,
        }
    } 
    ++ {
        secondLevelmanager: {
            emailAddress: entry."2ndLevelManagerEmailAddress",            					 
            firstName: entry."2ndLevelManagerFirstName",
            fullName: entry."2ndLevelManagerFullName",
            lastName: entry."2ndLevelManagerLastName",
            personId: entry."2ndLevelManagerPersonId",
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
            staffNumber: entry.staffNumber,
            retirementDate: "***",
            phoneNum: entry.phoneNum,
            emailAddress: entry.emailAddress,
            personType: "***",
            personId: "***",
        }
    }
    ++ {
        position: {
            id: entry.positionId,
            name: entry.positionName,
            title: entry.positionTitle,
        }
        orderBy ($$)
    }
    ++ {
        contractualInfo: {
            appointmentType: "***",
            assignmentId: entry.assignmentId,
            contractStartDate: entry.contractStartDate,
            contractEndDate: entry.contractEndDate,
            country: entry.country,
            countryCode: entry.countryCode,
            dutyCode: entry.dutyCode,
            effectiveStartDate: entry.effectiveStartDate,
            effectiveEndDate: entry.effectiveEndDate,
            entryOnDutyUn: entry.entryOnDutyUn,
            entryOnDutyWho: entry.entryOnDutyWho,
            fte: "***",
            grade: "***",
            majorOffice: entry.majorOffice,
            nationality: entry.nationality,  
            nationalityCode: entry.nationalityCode,          
            officialDutyStation: entry.officialDutyStation,
        	DutyStationInfo:
        	{
	            locationId: entry.locationId,
	            locationCode: entry.locationCode,
	            locationAddressLine1: entry.addressLine1,
	            locationAddressLine2: entry.addressLine2,
	            locationAddressLine3: entry.addressLine3,
	            locationPostalCode: entry.postalCode,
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