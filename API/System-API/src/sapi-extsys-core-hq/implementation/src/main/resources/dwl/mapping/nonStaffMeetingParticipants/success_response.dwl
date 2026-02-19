output application/json
/*
 * 20240612 - sai vanukuru - original version -  maps response in case of complete success related to int1052
 */
---
(vars.responsePayload default []) ++ 
	((payload.data.pathParams.id distinctBy $) map {
    	"cventId": $,
    	"status": "P"
	})