%dw 2.0
/*
 * 20250724 - Jagath Vasarla - Initial Draft for INT1041
 * 20250813 - Jagath Vasarla - Updated vendorContactId
 * 20250814 - Jagath Vasarla - Updated Contact Details
 * 20250818 - Jagath Vasarla - Added vendorSiteId in Contact Details
 * 20250819 - Jagath Vasarla - Updated emailIdRef for dummy email
 * 20250819 - Jagath Vasarla - Updated Dummy email status
 * 20250908 - Snehith Pabba - Updated flags for other emails
 */
fun siteInActive(site) = if(!isEmpty(site.siteInactiveDate) and (site.siteInactiveDate as Date) < now()) "Y" else "N"
fun status(supplier) = if (!isEmpty(supplier.endDateActive) and  (supplier.endDateActive as Date) < now()) "INACTIVE" else if (supplier.holdAllPaymentsFlag == "Y") "HOLD" else if (supplier.holdFlag == "Y") "HOLD" else "ACTIVE"
output application/json  
---
{
  "vendorId": payload.vendorId[0],
  "vendorName": payload.vendorName[0],
  "vendorTypeLookupCode": payload.vendorTypeLookupCode[0], 
  "vendorNum": payload.vendorNum[0],
  "endDateActive": payload.endDateActive[0],
  "supplierStatus": status(payload[0]),
  "address": payload map ((address, index) -> {
    "vendorSiteId": address.vendorSiteId,
    "vendorSiteCode": address.vendorSiteCode,
    "siteHoldAllPayFlag": address.siteHoldAllPayFlag,
    "currencyCode": address.currencyCode,
    "termsId": address.termsId,
    "addressId": address.addressId,
    "siteInActive": siteInActive(address),
    "primaryAddrFlag": if(address.primaryAddrFlag == "Y")"1" else "0",
    "countryCode": address.countryCode,
    "addressLine1": address.addressLine1,
    "addressLine2": address.addressLine2,
    "city": address.city,
    "zip": address.zip,
    "region": address.region,
    "subRegion": address.subRegion,
    "citySubdivision": address.citySubdivision,
    "emails": flatten((payload filter ((item, index) -> item.addressId == address.addressId)) map ((emailData, index) ->
    (emailData.emailAddress default "" splitBy "; ") map (email,index) -> {
      "emailAddress": email,
      "emailIdRef": if(!isEmpty(emailData.vendorSiteId))[payload.vendorNum[0], emailData.vendorSiteId,email] joinBy ("-") else "",
      "primaryEmailFlag": "0",
      "siteInActive": if(siteInActive(emailData) == "N" and (status(payload[0])) == "ACTIVE") "N" else "Y",
      "siteHoldAllPayFlag": if(emailData.siteHoldAllPayFlag == "N" and payload.holdAllPaymentsFlag[0] == "N") "N" else "Y"

    }
  )) distinctBy ((item, index) -> item ) default [] ++ 
  [{
      "emailAddress": "undelivered-issue@who.int",
      "emailIdRef": [payload.vendorNum[0], "undelivered-issue@who.int"] joinBy ("-"),
      "siteInActive": if(status(payload[0]) == "ACTIVE") "N" else "Y",
      "primaryEmailFlag": "1",
      "siteHoldAllPayFlag": payload.holdAllPaymentsFlag[0],
    }],
    "contacts" : flatten(payload filter ((item, index) -> item.addressId == address.addressId) map ((contactData, index) -> (contactData.contactEmailId default "" splitBy "; ") map (contact,index) -> {
        "contactIdRef" : contactData.contactIdRef,
        "firstName": contactData.firstName,
        "lastName": contactData.lastName,
        "contactEmailRef": if(!isEmpty(contactData.vendorContactId) and !isEmpty(contactData.contactEmailId)) [payload.vendorNum[0],contactData.vendorSiteId, contactData.vendorContactId,contact] joinBy ("-") else "",
        "contactEmailId": contact,
        "siteInActive": siteInActive(address),
        "siteHoldAllPayFlag": address.siteHoldAllPayFlag,
        "countryCode": address.countryCode,
        "vendorSiteId": address.vendorSiteId
    }))  distinctBy ((item, index) -> item)
  }) distinctBy ((item, index) -> item.addressId),
}