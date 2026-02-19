%dw 2.0
/*
 * 20250729 - Aurelia Cadar - Create Cvent Bulk mapping
 * 20250827 - Aurelia Cadar - fixed requestId mapping 
 */
output application/json
---
{
    data: flatten(vars.sapResponse map ([
    {
    	pathParams: {
    		id: $.eventId,
    		budgetItemId: $.budgetItemId,
    		customFieldId: (payload.data filter $.code == "Travel ID")[0].id
    	},
    	dataRecord: {
    		id: (payload.data filter $.code == "Travel ID")[0].id,
    		value: [$.requestId]
    	}
    },
    {
    	pathParams: {
    		id: $.eventId,
    		budgetItemId: $.budgetItemId,
    		customFieldId: (payload.data filter $.code == "Travel Request Status")[0].id
    	},
    	dataRecord: {
    		id: (payload.data filter $.code == "Travel Request Status")[0].id,
    		value: if(isEmpty($.error)) ["TR Created"] else ["TR Error"]
    	}
    },
    (if(!isEmpty($.error)) {
    	pathParams: {
    		id: $.eventId,
    		budgetItemId: $.budgetItemId,
    		customFieldId: (payload.data filter $.code == "TR Error Notes")[0].id
    	},
    	dataRecord: {
    		id: (payload.data filter $.code == "TR Error Notes")[0].id,
    		value: [$.error]
    	}
    } else {}) ] filter(item) -> !isEmpty(item))),
    description: p("traveltieback.cventbulk.descriptionFlow1"),
    url:  p("traveltieback.cventbulk.url"),
    operation:  p("traveltieback.cventbulk.operation")
}