%dw 2.0
output application/json
ns wd urn:com.workday.report/CR_INT175_Duty_Stations
---
payload.wd#Report_Data.*wd#Report_Entry map (entry, index) ->
{
        "lastFunctionallyUpdated": entry.Last_Functionally_Updated,
        "organizationByName": entry.Organization_by_Name,
        "organizationByID": entry.Organization_by_ID,
        "inactive": entry.Inactive,
        "code": entry.Code,
        "countryName": entry.Country_Name,
        "countryCode": entry.Country_Code,
        "type": entry.Type,
        "subtype": entry.Subtype,
        "includedByOrganizations": entry.Included_by_Organizations,
        "region": entry.Region,
        "familyStatus": entry.Family_Status,
        "dangerPayFlag": entry.Danger_Pay_Flag,
        "homeLeaveEligibilityDuration": entry.Home_Leave_Eligibility_Duration,
        "rrAuthorizedDays": entry.R_R_Authorized_Days,
        "normalAssignmentLength": entry.NormalAssignmentLength,
        "hardshipLevel": entry.Hardship_Level,
        "dsCurrency": entry.DS_Currency,
        "availabilityDate": entry.Availability_Date,
        "ID": (entry.*Additional_DS_Attributes.ID[0] splitBy("; "))[0],
        "startDate": (entry.*Additional_DS_Attributes.ID[0] splitBy("; "))[1],
        "primaryDutyStationInACountry": entry.*Additional_DS_Attributes.primaryDutyStationInACountry[0],
        "rrTravelDays": entry.*Additional_DS_Attributes.R_R_TravelDays[0],
        "rrPerdiemDays": entry.*Additional_DS_Attributes.R_R_PerdiemDays[0],
        "reimbTransOfPrvOwnedAutoEntFlag": entry.*Additional_DS_Attributes.reimbTransOfPrvOwnedAutoEntFlag[0],
        "additionalShipmentAllowed": entry.*Additional_DS_Attributes.additionalShipmentAllowed[0],
        "rrDestination1": entry.*Additional_DS_Attributes.R_R_Destination_1[0],
        "rrDestination2": entry.*Additional_DS_Attributes.R_R_Destination_2[0],
        "rrDestination3": entry.*Additional_DS_Attributes.R_R_Destination_3[0],
        "rrDestinations": entry.*Additional_DS_Attributes.R_R_Destinations[0],
        "rrFrequency": entry.R_R_Frequency,
        "inactiveDate": entry.Inactive_Date
}