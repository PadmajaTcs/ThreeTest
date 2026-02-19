%dw 2.0
output application/json
/*
 * 20240623 - sai vanukuru - original version - post contact to cvent payload for int1052
 * 20240626 - sai vanukuru - changes done to handle truncation if we receive null from GSM
 * 20240711 - sai vanukuru - name truncation updated to 0 to 28 and 48
 */
---
[{
    "firstName": if(vars.gsmPayload.firstName != null and (sizeOf(vars.gsmPayload.firstName) > 30)) vars.gsmPayload.firstName[0 to 28] ++ "|" else vars.gsmPayload.firstName default null,
    "lastName": if(vars.gsmPayload.lastName != null and (sizeOf(vars.gsmPayload.lastName) > 50))vars.gsmPayload.lastName[0 to 48] ++ "|" else vars.gsmPayload.lastName default null,
    "middleName": if(vars.gsmPayload.middleName != null and (sizeOf(vars.gsmPayload.middleName) > 30)) vars.gsmPayload.middleName[0 to 28] ++ "|" else vars.gsmPayload.middleName default null,
    "email": vars.gsmPayload.emailAddress,
    "title": vars.gsmPayload.title,
    "mobilePhone": vars.gsmPayload.phone,
    "homeAddress": {
      "address1": vars.gsmPayload.addressLine1,
      "address2": vars.gsmPayload.addressLine2,
      "address3": vars.gsmPayload.addressLine3,
      "city": vars.gsmPayload.city,
      "postalCode": vars.gsmPayload.zip,
      "countryCode": vars.gsmPayload.countryCode
    }
}]
