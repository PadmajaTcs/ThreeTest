%dw 2.0
/*
 * 20250616 - satyam pisal - initial code to map statuses back to Cvent
 */
output application/json
---
payload map {
	cventId: $.cventId,
	statusFlag: $.statusFlag,
	(errorMessage: $.errorMessage) if(!isEmpty($.errorMessage))
}