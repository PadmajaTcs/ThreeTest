%dw 2.0
/*
 * 20250707 - snehith pabba -  initial file drafted for INT-1088
 */
output application/json
---
payload map ((item, index) -> 
{
    "locationName": item.locationName,
    "locationDescription": item.locationDescription,
    "shipToSiteFlag": item.shipToSiteFlag,
    "receivingSiteFlag": item.receivingSiteFlag,
    "billToSiteFlag": item.billToSiteFlag,
    "addressLine1": item.addressLine1,
    "addressLine2": item.addressLine2,
    "addressLine3": item.addressLine3,
    "townOrCity": item.townOrCity,
    "country": item.country,
    "postalCode": item.postalCode,
    "region1": item.region1,
    "inactiveDate": item.inactiveDate,
    "legalAddressFlag": item.legalAddressFlag,
    "addressStyle": item.addressStyle,
    "telephoneNumber1": item.telephoneNumber1,
    "consigneeContactName": item.consigneeContactName,
    "consigneeContactTitle": item.consigneeContactTitle,
    "locationRefId": item.locationRefId,
    "internalLocation": item.internalLocation,
    "statusFlag" : item.statusFlag,
    "creationDate": item.creationDate,
    "batchId" : item.batchId,
    "statusFlag" : item.statusFlag,
    "runDate" : item.runDate
})