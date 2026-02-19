%dw 2.0
/*
 * 20240619 - satyam pisal - original version - prepares create contact input payload for int481aa
 * 20240711 - sai vanukuru - name truncation updated to 0 to 28 and 48
 */
output application/json
---
[{
    "firstName": if(vars.gsmPayload.firstName != null and (sizeOf(vars.gsmPayload.firstName) > 30)) vars.gsmPayload.firstName[0 to 28] ++ "|" else vars.gsmPayload.firstName default null,
    "lastName": if(vars.gsmPayload.lastName != null and (sizeOf(vars.gsmPayload.lastName) > 50))vars.gsmPayload.lastName[0 to 48] ++ "|" else vars.gsmPayload.lastName default null,
    "middleName": if(vars.gsmPayload.middleName != null and (sizeOf(vars.gsmPayload.middleName) > 30)) vars.gsmPayload.middleName[0 to 28] ++ "|" else vars.gsmPayload.middleName,
    "email": vars.gsmPayload.emailAddress,
    "title": vars.gsmPayload.title,
    "mobilePhone": vars.gsmPayload.phone,
    "homeAddress": {
      "address1": vars.gsmPayload.addressLine1,
      "address2": vars.gsmPayload.addressLine2,
      "address3": vars.gsmPayload.addressLine3,
      "city": vars.gsmPayload.city,
      "postalCode": vars.gsmPayload.postalCode,
      "countryCode": vars.gsmPayload.countryCode
    }
}]
