output application/json
/*
 * 20240604 - satyam pisal - original version -  maps response in case of partial failure related to int1049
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