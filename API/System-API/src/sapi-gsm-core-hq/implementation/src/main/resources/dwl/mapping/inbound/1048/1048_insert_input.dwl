%dw 2.0
/*
 * 20250612 - satyam pisal -  input params for bulk insert
 * 20250704 - satyam pisal - updated date of birth format
 */
output application/json
---
payload map {
  "first_name": $.firstName,
  "middle_name": $.middleName,
  "last_name": $.lastName,
  "email": $.email,
  "title": $.title,
  "sex": $.gender,
  "company": $.company,
  "alternate_email": $.alternateEmail,
  "mobile_phone": $.mobilePhone,
  "work_phone": $.workPhone,
  "address_line1": $.homeAddress.address1,
  "address_line2": $.homeAddress.address2,
  "address_line3": $.homeAddress.address3,
  "city": $.homeAddress.city,
  "area_code": $.homeAddress.regionCode,
  "postal_code": $.homeAddress.postalCode,
  "country_code": $.homeAddress.countryCode,
  "cvent_id": $.id,
  "affiliation": $.affiliation,
  "cost_center": $.costCenter,
  "currency_code": $.currency,
  "date_of_birth": ($.dateOfBirthCustom as DateTime as String {format: "dd-MMM-yyyy"}) default null,
  "department": $.department,
  "duty_station": $.dutyStation,
  "entity": $.entity,
  "position": $.position,
  "region": $.region,
  "supplier_type": $.supplierType,
  "title_prefix": $.titlePrefix,
  "traveler_capacity": $.travelerCapacity,
  "unit_name": $.unitName,
  "who_travel_manager": $.whoTravelManager,
  "concur_last_modified_by": $.lastModifiedBy,
  "concur_created_by": $.createdBy,
  "run_date": $.runDate,
  "batch_id": vars.batchId
}