output application/json
/*
 * 20240604 - satyam pisal - original version -  maps response in case of complete success related to int1049
 */
---
(vars.responsePayload default []) ++ 
	((payload.data.pathParams.id distinctBy $) map {
    	"cventId": $,
    	"status": "P"
	})