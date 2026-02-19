%dw 2.0
output application/java
---
{
	"query": "INSERT INTO " ++ p("azure.config.purchaseorder.table") ++ " (REQUEST_ID, SOURCE_APP_NAME, TRAVELLER_UUID, START_DATE, END_DATE, REQUEST_APPROVAL_DATE, TRAVEL_TYPE, CAPACITY, SUPPLIER_CATEGORY, TRL_RULE_CLASS, RECORD_CREATION_DATE, RECORD_LAST_UPDATE_DATE) VALUES (:requestId, :sourceAppName, :travellerUuid, :startDate, :endDate, :requestApprovalDate, :travelType, :capacity, :supplierCategory, :trlRuleClass, :recordCreationDate, :recordLastUpdateDate);",
	"params": {
		"requestId": payload.requestId,
		"sourceAppName": payload.sourceAppName,
		"travellerUuid": payload.travellerUuid,
		"startDate": payload.startDate,
		"endDate": payload.endDate,
		"requestApprovalDate": payload.requestApprovalDate,
		"travelType": payload.travelType,
		"capacity": payload.capacity,
		"supplierCategory": payload.supplierCategory,
		"trlRuleClass": payload.trlRuleClass,
		"recordCreationDate": payload.recordCreationDate,
		"recordLastUpdateDate": payload.recordLastUpdateDate
	}
}