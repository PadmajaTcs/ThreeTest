%dw 2.0
output application/json
/*
* INT 329 - Create order invoice failure mail
* 20240617 - Marius Paraschiv + Mapping for order invoice failure mail
* 20240729 - Marius Paraschiv + Update mapping for message details
*/
fun messageDet(info) = (info flatMap ($ pluck ($$ ++ ": " ++ $))) joinBy '<br>'
var errorsMes = payload.childErrors.errorMessage[0].payload.previousErrors
---
{
	notificationcategory: "Error",
	IntegrationID:  "329",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (if(!isBlank(errorsMes)) {
		errors: messageDet(errorsMes)
	}else {
	   	errors: error.description default ""}).errors,
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/implementation/src/main/mule/workday2workday/orderinvoice.xml",
	MessageUniqueId: "f15e713f-5907-432e-a60f-c1fc4bd536c7"
}