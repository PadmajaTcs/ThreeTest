%dw 2.0
/*
 * 20250729 - Aurelia Cadar - Create Cvent Bulk mapping
 * 20250828 - Aurelia Cadar - Changed travelStatus mapping
 */
output application/json
---
{
    data: payload map ({
    	pathParams: {
    		id: $.eventId,
    		budgetItemId: $.budgetItemId,
    		customFieldId: (vars.budgetItem.data filter $.code == "Travel Request Status")[0].id
    	},
    	dataRecord: {
    		id: (vars.budgetItem.data filter $.code == "Travel Request Status")[0].id,
    		value: [$.travelStatus]
    	}
    }),
    description: p("traveltieback.cventbulk.descriptionFlow2"),
    url: p("traveltieback.cventbulk.url"),
    operation: p("traveltieback.cventbulk.operation")
}