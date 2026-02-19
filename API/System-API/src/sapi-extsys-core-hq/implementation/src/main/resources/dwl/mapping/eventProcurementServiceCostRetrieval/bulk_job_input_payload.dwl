%dw 2.0
/*
 * 20250709 - abhishek sonavane - original version - prepares bulk job input payload for int1058
 * 20250724 - abhishek sonavane - added default values
 * 20251013 - sai vanukuru - added mapping for inviteeId and contactId
 */
import substring from dw::core::Strings
output application/json
var Budgeted = Mule::p('cvent.properties.eventProcurementCostRetrieval2CVENT.Budgeted')
var Contracted = Mule::p('cvent.properties.eventProcurementCostRetrieval2CVENT.Contracted')
var Committed = Mule::p('cvent.properties.eventProcurementCostRetrieval2CVENT.Committed')
var Actual = Mule::p('cvent.properties.eventProcurementCostRetrieval2CVENT.Actual')	
---
 
{
    "data": payload map(item,index)->
        
        {
            "pathParams": {
                "id": item.eventId,
                "budgetItemId": item.itemId
            },
            "dataRecord": {
                "costType": item.costType,
                "name": item.itemName,
                "category": {
                    "id": item.categoryId
                },
                "subCategory": {
                    "id": item.subCategoryId
                },
                "status": "PENDING",
                "date": item.itemDate as DateTime as String {format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"},
                "costIncludesTaxGratuity": false,
                "calculateTaxOnGratuity": false,
                "gratuityType": "PERCENTAGE",
                "currency": item.currencyCode,
                "conversionRateLocked": false,
                "conversionRate": item.conversionRate,
                "costDetail": [
                    {
                        "id": Budgeted,
                        "units": 1.0,
                        "cost": item.budgetedCost,
                        "taxDetail": []
                    },
                    {
                        "id": Contracted,
                        "units": 1.0,
                        "cost": item.requisitionAmount default 0,
                        "taxDetail": []
                    },
                    {
                        "id": Committed,
                        "units": 1.0,
                        "cost": item.poAmount default 0,
                        "taxDetail": []
                    },
                    {
                        "id": Actual,
                        "units": 1.0,
                        "cost": item.invoiceAmount default 0,
                        "taxDetail": []
                    }
                ],
                "associatedRegistrants": if((item.inviteeId == null) and (item.contactId == null)) [] else [
	                {
	                	"inviteeId": item.inviteeId default "",
	                	"contactId": item.contactId default ""
	                }
	             ]
            }
        },
    "description": "Update All budget items INT1058",
    "url": "/events/{id}/budget-items/{budgetItemId}",
    "operation": "PUT"
}
 