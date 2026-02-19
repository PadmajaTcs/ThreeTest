%dw 2.0
output application/json
var defaultdate = now()
---
{
	"duration": ((vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
	"totalRecords": vars.totalRecords.totalRecords default 0,
	"page": vars.eventQueryParams.page as Number,
	"pageSize": vars.totalRecords.totalOnPage as Number default 0,
	"totalPages": ceil(vars.totalRecords.totalRecords as Number /vars.eventQueryParams.pageSize as Number default 0),
	"asOf": vars.asoftimestampfile,
	"workerData": vars.eventQueryParams.workerData default "",
	"data": payload
}