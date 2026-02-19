%dw 2.0
output application/json skipNullOn = "everywhere"
/*
 * 20240609 - satyam pisal - original version - prepares get contacts response
 */
var runDate = (now() >> "CET") as String {format: "dd-MMM-yyyy HH:mm:ss"}
var removedFields = ["created","lastModified", "optOut", "deleted", "customFields", "primaryAddressType", "workAddress"]
---
payload map (
    ($ -- removedFields)
    ++ {
        "affiliation": ($.customFields filter ((item, index) -> item.name == "Affiliation"))[0].value[0],
        "costCenter": ($.customFields filter ((item, index) -> item.name == "Cost Center"))[0].value[0],
        "currency": ($.customFields filter ((item, index) -> item.name == "Currency"))[0].value[0],
        "dateOfBirthCustom": ($.customFields filter ((item, index) -> item.name == "Date of Birth Custom"))[0].value[0],
        "department": ($.customFields filter ((item, index) -> item.name == "Department"))[0].value[0],
        "dutyStation": ($.customFields filter ((item, index) -> item.name == "Duty Station"))[0].value[0],
        "entity": ($.customFields filter ((item, index) -> item.name == "Entity"))[0].value[0],
        "position": ($.customFields filter ((item, index) -> item.name == "Position"))[0].value[0],
        "region": ($.customFields filter ((item, index) -> item.name == "Region"))[0].value[0],
        "supplierType": ($.customFields filter ((item, index) -> item.name == "Supplier Type"))[0].value[0],
        "titlePrefix": ($.customFields filter ((item, index) -> item.name == "Title/Prefix"))[0].value[0],
        "travelerCapacity": ($.customFields filter ((item, index) -> item.name == "Traveler Capacity"))[0].value[0],
        "unitName": ($.customFields filter ((item, index) -> item.name == "Unit Name"))[0].value[0],
        "whoTravelManager": ($.customFields filter ((item, index) -> item.name == "WHO Travel Manager Email"))[0].value[0],
        "runDate": runDate
    }
)