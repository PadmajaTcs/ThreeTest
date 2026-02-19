output application/json
/*
 * 20240619 - satyam pisal - original version -  maps response in case of complete success related to int481aa
 */
---
(vars.responsePayload default []) ++ 
	((payload.data.pathParams.id distinctBy $) map {
    	"cventId": $,
    	"status": "P"
	})