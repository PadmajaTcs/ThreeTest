%dw 2.0
/*
 * 20250707 - snehith pabba - inital file drafted for INT-1088
 * 20250729 - snehith pabba - Added sysDate logic
 */
import withMaxSize from dw::core::Strings
output application/json
var sysDate = (now() >> "CET") as String {format:"dd-MM-YYYY HH:mm:ss"}
---
payload map ((item, index) -> 
{
    "locationName" : item.locationname,
    "locationDescription" : item.locationname,
    "shipToSiteFlag": "Y",
    "receivingSiteFlag" : "Y",
    "billToSiteFlag" : "Y",
    "addressLine1" : item.addressline1  withMaxSize 240,
    "addressLine2" : item.addressline2 withMaxSize 240,
    "addressLine3" : item.addressline3 withMaxSize 240,
    "townOrCity" : item.primaryaddresscity,
    "country" : item.primaryaddresscountryisocode,
    "postalCode" : item.primaryaddresspostalcode,
    "region1" : item.countryregionname,
    "inactiveDate" : item.inactiveeffectivedate.timestamp as DateTime as String {format:"dd-MM-YYYY HH:mm:ss"} default null,
    "legalAddressFlag" : "N",
    "addressStyle" : "XX",
    "telephoneNumber1" : item.primaryphonenumber,
    "consigneeContactName": item.consigneecontactname,
    "consigneeContactTitle": item.consigneecontacttitle,
    "locationRefId" : item.location,
    "internalLocation" : item.internallocation,
    "creationDate" : sysDate,
    "batchId" : vars.batchId,
    "statusFlag" : "N",
    "runDate" : sysDate
})