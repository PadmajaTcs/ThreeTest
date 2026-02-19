%dw 2.0
/*
 * 20250604 - ramya shenoy - initial file drafted for 103 AA+
 * 20250730 - ramya shenoy - update to filter the data where payment term is not null and error scenario
 * 20250811 - ramya shenoy - updated logic for error scenario
 */
output application/json
var id = vars.paymentId
var paymentError = vars.gsmInboundResponse filter ((it, ind) -> it.objectType == 'XXWHO_CEM_AWARD_PAY_TERM_STG')
---
if ( !(isEmpty(vars.gsmInboundResponse.errorMessage)) ) id map((item, index) -> 
{
	"id": item,
	(paymentError)
})
else
(vars.gsmInboundResponse filter ((it, ind) -> it.paymentTermId != null)) map((item, index) -> 
{
	"id": id[index],
	(item)
})