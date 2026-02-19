output application/json
/*
 * 20250709 - abhishek sonavane - original version -  maps response in case of partial failure related to int1058
 */
var bulkJobErrorEventIds = vars.bulkJobResultsResponse.data.pathParams.id distinctBy $
---
(vars.responsePayload default []) ++ 
	((bulkJobErrorEventIds map {
    	"eventId": $,
    	"status": "F"
	}))