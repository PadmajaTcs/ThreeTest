%dw 2.0
output application/json
fun mapGenderId(genderID) = genderID match {
	case "Male" -> 1
	case "Female" -> 2
	else -> 3
}
/*
 * 20230512 - Blagojche Rajchinoski: 
 * 20240902 - Aurelia Cadar - mapping function for GenderId
 * 20240924 - Aurelia Cadar - mapping fix for DateOfBirth
 * 20260107 - Aurelia Cadar - mapping fix for DateOfBirth
 */
---
{
    "EndUser":
    {
        "Id": payload.Id,
        "FirstName": payload.FirstName,
        "LastName": payload.LastName,
        "Entity": payload.Entity,
        "EntityAcronym": payload.EntityAcronym,
        "Email": payload.Email
    },
    "SearchCriteria":
    {
        "Reference": payload.SearchReference,
        "FirstName": payload.ApplicantFirstName,
        "LastName": payload.ApplicantLastName,
        "CountryCode": payload.ApplicantCountryCode,
        "DateOfBirth": payload.ApplicantDateOfBirth as String {format:"dd/MM/yyyy"} default "01/01/1900",
        "GenderId": mapGenderId(payload.ApplicantGender) as Number,
        "IndexNo": payload.ApplicantIndexNo
    }
}
