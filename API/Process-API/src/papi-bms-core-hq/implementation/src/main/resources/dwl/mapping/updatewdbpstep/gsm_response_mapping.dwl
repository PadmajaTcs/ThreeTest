%dw 2.0
/*
 * #20250617 - Sunip Bhattacharyya - added gsm response mapping
 * #20250709 - ankush goel - update mapping
 * 20261901 - ankush goel - fix issue with camel case
 */
output application/json
---
vars.response ++ ((vars.gsmResponse default []) map ((gsmRecord, index) -> {
	integrationId : payload.integrationId default null,
	batchId : gsmRecord.batchId default null,
	bpEventId : gsmRecord.bpEventId default null,
	statusFlag : gsmRecord.statusFlag default null,
	reqNumber : gsmRecord.reqNumber default null,
	errorMessage : gsmRecord.errorMessage default null,
	poNumber : gsmRecord.poNumber default null
})) default []