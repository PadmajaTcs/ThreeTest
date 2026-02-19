output application/json
/*
 * 20240619 - satyam pisal - original version -  maps response in case of partial failure related to int481aa
 */
var bulkJobErrorCventIds = vars.bulkJobResultsResponse.data.pathParams.id distinctBy $
var inputCventIds = payload.data.pathParams.id distinctBy $
---
(vars.responsePayload default []) ++ 
	((bulkJobErrorCventIds map {
    	"cventId": $,
    	"status": "F"
	}) ++ (((inputCventIds -- bulkJobErrorCventIds)) map {
    	"cventId": $,
    	"status": "P"
	}))