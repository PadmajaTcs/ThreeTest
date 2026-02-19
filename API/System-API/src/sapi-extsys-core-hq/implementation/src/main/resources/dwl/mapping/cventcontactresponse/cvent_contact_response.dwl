%dw 2.0
output application/json skipNullOn = "everywhere"
/*
 * 20240609 - jagath vasarls - original version - prepares get contacts response for 1050
 * 20251009 - sai vanukuru - added mapping for title from custom fields
 */
var runDate = (now()) as String {format: "dd-MMM-yyyy HH:mm:ss"}
var removedFields = ["created", "title", "lastModified", "optOut", "deleted", "customFields", "primaryAddressType", "workAddress","_links"]
---
payload map (
    ($ -- removedFields)
    ++ {
    	"title": ($.customFields filter ((item, index) -> item.name == "Title/Prefix"))[0].value[0],
        "wdIntegrationStatus":($.customFields filter ((item, index) -> item.name == "WD Integration Status"))[0].value[0],
        "whoSupplierID":($.customFields filter ((item, index) -> item.name == "WHO Supplier ID"))[0].value[0],
        "costCenter": ($.customFields filter ((item, index) -> item.name == "Cost Center"))[0].value[0],
        "dutyStation": ($.customFields filter ((item, index) -> item.name == "Duty Station"))[0].value[0],
        "entity": ($.customFields filter ((item, index) -> item.name == "Entity"))[0].value[0],
        "region": ($.customFields filter ((item, index) -> item.name == "Region"))[0].value[0],
        "supplierType": ($.customFields filter ((item, index) -> item.name == "Supplier Type"))[0].value[0],
        "travelerCapacity": ($.customFields filter ((item, index) -> item.name == "Traveler Capacity"))[0].value[0],
        "unitName": ($.customFields filter ((item, index) -> item.name == "Unit Name"))[0].value[0],
        "whoTravelManager": ($.customFields filter ((item, index) -> item.name == "WHO Travel Manager Email"))[0].value[0],
        "runDate": runDate
    }
)