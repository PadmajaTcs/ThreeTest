%dw 2.0
output application/java
---
{
	"requestId": vars.travelRequestDetails.requestId,
	"sourceAppName": "Concur",
	"travellerUuid":  vars.travelRequestDetails.owner.id,
	"startDate": vars.travelRequestDetails.startDate,
	"endDate": vars.travelRequestDetails.endDate,
	"requestApprovalDate": now() as Date,
	"travelType": vars.travelRequestDetails.custom8.code,
	"capacity": vars.travelRequestDetails.custom16.code,
	"supplierCategory": vars.travelRequestDetails.custom5.code,
	"trlRuleClass": (vars.spendUser."urn:ietf:params:scim:schemas:extension:spend:2.0:User".customData filter $.id == "custom21")[0].value,
	"recordCreationDate": now() as Date,
	"recordLastUpdateDate": now() as Date
}