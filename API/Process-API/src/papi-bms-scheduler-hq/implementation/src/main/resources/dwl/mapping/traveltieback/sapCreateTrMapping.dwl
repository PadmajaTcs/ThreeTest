%dw 2.0
/*
 * 20250729 - Aurelia Cadar - Create Sap TR request mapping
 * 20250826 - Aurelia Cadar - Updated custom1 field mapping
 * 20251216 - Aurelia Cadar - Updated custom3 and custom4 mapping
 */
import first from dw::core::Strings
output application/json
---
{
	businessPurpose: payload.eventTitle,
	name: payload.eventTitle first 32,
	custom1: {
		value: payload.budgetItemCostCenterId
	},
	custom2: {
		value: payload.budgetItemProjectId
	},
	custom3: {
		value: vars.concurTask.content[0].id
	},
	custom4: {
		value: vars.concurGrant.content[0].id
	},
	custom5: {
		value: payload.custom5
	},
	custom7: {
		value: p("traveltieback.travelrequest.custom7")
	},
	custom8: {
		value: p("traveltieback.travelrequest.custom8")
	},
	custom13: {
		value: "CV-" ++ (payload.confirmationNumber as String default "")
	},
	custom14: {
		value: payload.budgetItemPlannedBudget
	},
	custom16: {
		value: payload.custom13
	},
	custom17: {
		value: payload.eventStart.timestamp as Date default null
	},
	custom18: {
		value: payload.eventEnd.timestamp as Date default null
	},
	policy: {
		id: p("traveltieback.travelrequest.policyid")
	}
	
}