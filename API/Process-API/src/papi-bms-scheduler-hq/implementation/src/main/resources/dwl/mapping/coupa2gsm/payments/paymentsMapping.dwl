%dw 2.0
/*
 * 20250526 - Aurelia Cadar - Created mapping file
 * 20250616 - Aurelia Cadar - added default values
 */
import * from dw::core::Strings
output application/java
---
vars.coupaAggregatedData << {
	"dealer_code": if(!isEmpty(vars.user.login)) (upper(vars.user.login substringBefore "@") first 10) else null,
	"company_code": payload.entity.abbreviation first 7,
	"deal_date": payload.createdAt as Date as String {format: "yyyy-MM-dd"} default null,
	"transfer_date": payload.executionDate as Date as String {format: "yyyy-MM-dd"} default null,
	"from_bank_code": vars.firstAccount[0].account.glAccountNumber first 6,
	"from_account_name": vars.firstAccount[0].account.glAccountNumber first 20,
	"portfolio": "BANKTFR",
	"product_type": "BANKTFR",
	"comments": (payload.integerId default "") ++ " " ++ ((vars.firstAccount[0].account.glAccountNumber first 20) default "") ++ " " ++ ((vars.secondAccount[0].account.glAccountNumber first 20) default ""),
	"pay_amount": payload.amount,
	"to_bank_code": vars.secondAccount[0].account.glAccountNumber first 6,
	"to_account_name": vars.secondAccount[0].account.glAccountNumber first 20,
	"created_on": now() as Date as String {format: "yyyy-MM-dd"},
	"batch_id": vars.batchId
}