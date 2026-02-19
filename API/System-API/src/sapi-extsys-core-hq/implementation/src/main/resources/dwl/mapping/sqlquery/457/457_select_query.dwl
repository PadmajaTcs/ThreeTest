%dw 2.0
/*
* INT 457 - Generic Locations
* 20241219 - Aurelia Cadar - Create query for generic locations
* 20250320 - Alex Stan + fix typo for latitude
* 20250814 - Aurelia Cadar - added new fields to query
* 20250821 - Aurelia Cadar - Replaced "active" field with "inactive"
*/
fun maplocationWID(locationUsage) = locationUsage match {
	case 'Training Room' -> "TRAINING ROOM"
	case 'Extended Enterprise Affiliation' -> "EXTENDED ENTERPRISE AFFILIATION"
	case 'Ship-To' -> "SHIP-TO"
	case 'Housing' -> "HOUSING"
	case 'Off-Site Recruiting' -> "OFFSITE RECRUITING"
	case 'Job Posting' -> "JOB POSTING"
	case 'Payroll Tax' -> "PAYROLL TAX"
	case 'Par' -> "PAR"
	case 'Instructional' -> "INSTRUCTIONAL"
	case 'Campus' -> "CAMPUS"
	case 'Inventory' -> "INVENTORY"
	case 'Work Space' -> "WORK SPACE"
	case 'Business Asset' -> "BUSINESS ASSET"
	case 'Business Site' -> "BUSINESS SITE"
	else -> ""
}
var locationUsage = vars.eventQueryParams.locationUsage splitBy (",")
var whereClause = ((locationUsage map ("locationUsage LIKE '%" ++ maplocationWID($) ++ "%'")) default []) ++ [("dateOfLastChange >= :lastUpdateDate") if (!isEmpty(vars.eventQueryParams.lastUpdateDate))]
var table = if(vars.eventQueryParams.source == "change") p("azure.config.457.tableDelta") else p("azure.config.457.table")
var baseQuery = "select location as locationId,
 locationName,
 timeZone,
 latitute as latitude,
 longitude,
 inactive,
 locationUsage,
 locationType,
 isWarehouse,
 isDC,
 dateOfLastChange as lastUpdateDate,
 createdMoment as locationCreationDate,
 isPrimaryAddress as primaryAddress,
 primaryAddressWorkdayId as addressWorkdayID,
 addressLine1, 
 addressLine2,
 primaryAddressCity as townOrCity,
 postalCode, 
 country,
 primaryAddressCountryISOCode as countryCode,
 primaryAddressCountryAlpha3Code as countryCodeAlpha3,
 primaryAddressIsShipping as isShipping,
 primaryAddressIsBilling as isBilling, 
 primaryAddressCreatedMoment as addressCreationDate,
 primaryAddressStateISOCode as stateCode,
 primaryAddressRegionOfCity as regionOfCity,
 countryRegion,
 primaryAddressEffectiveDate as addressEffectiveDate,
 areaCode as phoneAreaCode,
 internationalPhoneCode as phoneCountryCode,
 phoneNumber,
 inactiveEntryDateTime,
 inactiveEffectiveDate,
 isInventory,
 consigneeContactTitle,
 consigneeContactName,
 shippingRegion,
 count (1) over () as maxRecords from " ++ table
var pagesize = (vars.eventQueryParams.pageSize default "100") as Number
var page = ((vars.eventQueryParams.page default "1") as Number - 1) * pagesize
var finalQuery = baseQuery ++ (if(!isEmpty(whereClause)) (" WHERE " ++ (whereClause joinBy " AND ")) else "") ++ " ORDER BY locationId OFFSET " ++ page ++ " rows fetch next " ++ pagesize ++ " rows only"
output application/java
---
{
    query: finalQuery,
    params: {
    	lastUpdateDate: vars.eventQueryParams.lastUpdateDate
    }
}