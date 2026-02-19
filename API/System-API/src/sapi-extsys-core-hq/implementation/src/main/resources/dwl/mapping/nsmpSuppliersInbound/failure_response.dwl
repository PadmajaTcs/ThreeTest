output application/json
/*
 * 20240609 - satyam pisal - original version - maps response in case of complete failure related to int1048
 * 20240708 - satyam pisal - handled null payload
 */
---
(vars.responsePayload default []) ++ 
	(((payload.data.pathParams.id distinctBy $) default []) map {
    	"cventId": $,
    	"status": "F"
	})