output application/json
/*
 * 20240609 - satyam pisal - original version -  maps response in case of partial failure related to int1048
 */
var bulkJobErrorCventIds = vars.bulkJobResultsResponse.data.pathParams.id distinctBy $
---
(vars.responsePayload default []) ++ 
	((bulkJobErrorCventIds map {
    	"cventId": $,
    	"status": "F"
	}))