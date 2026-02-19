/*
 * 20250528 - Aurelia Cadar - created mapping file
 * 20250616 - Aurelia Cadar - added default values
 */
%dw 2.0
import * from dw::core::Strings
output application/java
---
vars.coupaAggregatedData << {
	"dealer_code": if(!isEmpty(vars.user.login)) (upper(vars.user.login substringBefore "@") first 10) else null,
	"company_code": vars.mmDeal.entity.abbreviation first 7,
	"cparty_code": vars.mmDeal.counterparty.abbreviation first 7,
	"portfolio_code": if(vars.mmDeal.currency == "USD") "IMF USD" else "IMF NUS",
	"deal_date": vars.mmDeal.tradedAt as Date as String {format: "yyyy-MM-dd"} default null,
	"deal_subtype": "INVEST",
	"product_type": if(!isEmpty(vars.mmDeal.currency)) vars.mmDeal.currency else "OTHERS",
	"currency": vars.mmDeal.currency,
	"principal_amount": vars.mmDeal.amount,
	"day_count_basis": upper(vars.mmDeal.interestMethod substringAfter "InterestMethod_") first 15,
	"start_date": vars.mmDeal.startDate as Date as String {format: "yyyy-MM-dd"} default null,
	"maturity_date": vars.mmDeal.endDate as Date as String {format: "yyyy-MM-dd"} default null,
	"initial_basis": "FIXED",
	"interest_rate": vars.mmDeal.interestRateInPercent,
	"fixed_until_date": vars.mmDeal.endDate as Date as String {format: "yyyy-MM-dd"},
	"mature_settlement_basis": "MF",
	"interest_due_on_dates": "NA",
	"payment_frequency": "ANNUAL",
	"interest_rounding": "R",
	"interest_includes": "F",
	"company_account": payload[0].account.glAccountNumber,
	"pricing_model": "NO_REVAL",
	"market_data_set": "DEFAULT SET",
	"external_cparty_no": vars.mmDeal.integerId,
	"batch_id": vars.batchId,
	"created_on": now() as Date as String {format: "yyyy-MM-dd"}
}