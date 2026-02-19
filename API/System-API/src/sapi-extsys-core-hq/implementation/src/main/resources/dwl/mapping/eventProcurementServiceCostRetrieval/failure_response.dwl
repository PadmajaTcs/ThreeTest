output application/json
/*
 * 20250709 - abhishek sonavane - original version - maps response in case of complete failure related to int1058
 */
---
(vars.responsePayload default []) ++ 
	(((payload.data.pathParams.id distinctBy $) default []) map {
    	"eventId": $,
    	"status": "F"
	})