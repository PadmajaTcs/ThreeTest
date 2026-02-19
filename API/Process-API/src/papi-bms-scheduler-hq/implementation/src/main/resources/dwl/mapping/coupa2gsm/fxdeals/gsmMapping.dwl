/*
 * 20250519 - Aurelia Cadar - created mapping file
 * 20250616 - Aurelia Cadar - mapping update for external_comments
 * 20250617 - Aurelia Cadar - conditions update
 * 20250623 - Aurelia Cadar - mapping fix
 * 20251031 - Aurelia Cadar - deal_subtype and product_type condition change
 * 20251103 - Aurelia Cadar - deal_subtype and product_type for NDF condition change
 */
%dw 2.0
import * from dw::core::Strings
var currencyBuy = if(vars.fxDeal.direction == "Buy") vars.fxDeal.currency1 else vars.fxDeal.currency2
var currencySell = if(vars.fxDeal.direction == "Sell") vars.fxDeal.currency1 else vars.fxDeal.currency2
var ndfApproveCurrencyBuy = if(vars.fxDeal.direction == "Buy") vars.fxDeal.currency2 else vars.fxDeal.currency1
var ndfApprovedCurrencySell = if(vars.fxDeal.direction == "Sell") vars.fxDeal.currency2 else vars.fxDeal.currency1
var ndfDealDate = if(!isEmpty(vars.fxDeal.fixingDate)) (vars.fxDeal.fixingDate as Date as String {format: "yyyy-MM-dd"} default null) else (vars.fxDeal.approvedAt as Date as String {format: "yyyy-MM-dd"} default null)
fun mapCurrencyAccount(currency) = currency match {
	case "EGP" -> p("fxdeals.currency.egp")
	case "INR" -> p("fxdeals.currency.inr")
	case "MYR" -> p("fxdeals.currency.myr")
	case "PHP" -> p("fxdeals.currency.php")
	else -> null
}
output application/java
---
(vars.coupaAggregatedData << (
	if((['FX', 'FS', 'FW'] contains vars.fxDeal.dealType.abbreviation) and vars.fxDeal.approvedStatus == "Yes" and (!isEmpty(vars.fxDeal.approvedAt) and vars.fxDeal.approvedAt as Date > vars.valueRun as Date)) {
		"dealer_code": if(!isEmpty(vars.user.login)) (upper(vars.user.login substringBefore "@") first 10) else null,
		"company_code": vars.fxDeal.entity.abbreviation first 7,
		"cparty_code": vars.fxDeal.counterparty.abbreviation first 20,
		"portfolio_code": vars.fxDeal.portfolio.abbreviation first 7,
		"limit_code": "FX",
		"deal_date": vars.fxDeal.tradedAt as Date as String {format: "yyyy-MMM-dd"} default null,
		"deal_subtype": if ((!isEmpty(vars.fxDeal.tradedAt)) and (!isEmpty(vars.fxDeal.valueDate)) and (vars.fxDeal.tradedAt as Date as String { format: "MM"} == (vars.fxDeal.valueDate as Date as String { format: "MM"})) and (vars.fxDeal.tradedAt as Date as String { format: "YYYY"} == (vars.fxDeal.valueDate as Date as String { format: "YYYY"})) and (vars.fxDeal.valueDate as Date <= (vars.fxDeal.tradedAt as Date + |P2D|))) "SPOT" else "FORWARD",
		"value_date": vars.fxDeal.valueDate as Date as String {format: "yyyy-MMM-dd"} default null,
		"currency_buy": currencyBuy,
		"currency_sell": currencySell,
		"transaction_rate": vars.fxDeal.rate,
		"product_type":  if ((!isEmpty(vars.fxDeal.tradedAt)) and (!isEmpty(vars.fxDeal.valueDate)) and (vars.fxDeal.tradedAt as Date as String { format: "MM"} == (vars.fxDeal.valueDate as Date as String { format: "MM"})) and (vars.fxDeal.tradedAt as Date as String { format: "YYYY"} == (vars.fxDeal.valueDate as Date as String { format: "YYYY"})) and (vars.fxDeal.valueDate as Date <= (vars.fxDeal.tradedAt as Date + |P2D|))) "SPOT" else "FORWARD",
		"buy_amount": if(vars.fxDeal.direction == "Buy") vars.fxDeal.amount else null,
		"sell_amount": if(vars.fxDeal.direction == "Sell") vars.fxDeal.amount else null,
		"buy_account_no": (payload filter $.currency == currencyBuy)[0].account.glAccountNumber,
		"sell_account_no": (payload filter $.currency == currencySell)[0].account.glAccountNumber,
		"pricing_model": "GL-Deal",
		"market_data_set": "DEFAULT SET",
		"external_comments": if(!isEmpty(vars.fxDeal.swapId) and vars.fxDeal.swapId != 0) ("Swap " ++ vars.fxDeal.swapId) else null,
		"external_cparty_no": vars.fxDeal.integerId,
		"batch_id": vars.batchId,
		"created_on": now() as Date as String {format: "yyyy-MM-dd"}
	} else if(vars.fxDeal.dealType.abbreviation == 'NDF' and vars.fxDeal.settlementRate as Number == 0 and (!isEmpty(vars.fxDeal.tradedAt) and vars.fxDeal.tradedAt as Date > vars.valueRun as Date)) {
		"dealer_code": if(!isEmpty(vars.user.login)) (upper(vars.user.login substringBefore "@") first 10) else null,
		"company_code": vars.fxDeal.entity.abbreviation first 7,
		"cparty_code": vars.fxDeal.counterparty.abbreviation first 20,
		"portfolio_code": vars.fxDeal.portfolio.abbreviation first 7,
		"limit_code": "FX",
		"deal_date": vars.fxDeal.tradedAt as Date as String {format: "yyyy-MM-dd"} default null,
		"deal_subtype": if ((!isEmpty(vars.fxDeal.tradedAt)) and (!isEmpty(vars.fxDeal.valueDate)) and (vars.fxDeal.tradedAt as Date as String { format: "MM"} == (vars.fxDeal.valueDate as Date as String { format: "MM"})) and (vars.fxDeal.tradedAt as Date as String { format: "YYYY"} == (vars.fxDeal.valueDate as Date as String { format: "YYYY"})) and (vars.fxDeal.valueDate as Date <= (vars.fxDeal.tradedAt as Date + |P2D|))) "SPOT" else "FORWARD",
		"value_date": vars.fxDeal.valueDate as Date as String {format: "yyyy-MM-dd"} default null,
		"currency_buy": currencyBuy,
		"currency_sell": currencySell,
		"transaction_rate": vars.fxDeal.rate,
		"product_type":  if ((!isEmpty(vars.fxDeal.tradedAt)) and (!isEmpty(vars.fxDeal.valueDate)) and (vars.fxDeal.tradedAt as Date as String { format: "MM"} == (vars.fxDeal.valueDate as Date as String { format: "MM"})) and (vars.fxDeal.tradedAt as Date as String { format: "YYYY"} == (vars.fxDeal.valueDate as Date as String { format: "YYYY"})) and (vars.fxDeal.valueDate as Date <= (vars.fxDeal.tradedAt as Date + |P2D|))) "SPOT" else "FORWARD",
		"buy_amount": if(vars.fxDeal.direction == "Buy") vars.fxDeal.amount else null,
		"sell_amount": if(vars.fxDeal.direction == "Sell") vars.fxDeal.amount else null,
		"buy_account_no": if(vars.fxDeal.direction == "Buy") mapCurrencyAccount(currencyBuy) else (payload filter $.currency == currencyBuy)[0].account.glAccountNumber,
		"sell_account_no": if(vars.fxDeal.direction == "Sell") mapCurrencyAccount(currencySell) else (payload filter $.currency == currencySell)[0].account.glAccountNumber,
		"pricing_model": "GL-Deal",
		"market_data_set": "DEFAULT SET",
		"external_comments": null,
		"external_cparty_no": vars.fxDeal.integerId,
		"batch_id": vars.batchId,
		"created_on": now() as Date as String {format: "yyyy-MM-dd"}
		
	} else if(vars.fxDeal.dealType.abbreviation == 'NDF' and vars.fxDeal.settlementRate as Number != 0 and vars.fxDeal.approvedStatus == "Yes" and (!isEmpty(vars.fxDeal.approvedAt) and vars.fxDeal.approvedAt as Date > vars.valueRun as Date)) {
		"dealer_code": if(!isEmpty(vars.user.login)) (upper(vars.user.login substringBefore "@") first 10) else null,
		"company_code": vars.fxDeal.entity.abbreviation first 7,
		"cparty_code": vars.fxDeal.counterparty.abbreviation first 20,
		"portfolio_code": "FOREX",
		"limit_code": "FX",
		"deal_date": ndfDealDate,
		"deal_subtype": if ((!isEmpty(ndfDealDate)) and (!isEmpty(vars.fxDeal.valueDate)) and (ndfDealDate as Date as String { format: "MM"} == (vars.fxDeal.valueDate as Date as String { format: "MM"})) and (ndfDealDate as Date as String { format: "YYYY"} == (vars.fxDeal.valueDate as Date as String { format: "YYYY"})) and (vars.fxDeal.valueDate as Date <= (ndfDealDate as Date + |P2D|))) "SPOT" else "FORWARD",
		"value_date": vars.fxDeal.valueDate as Date as String {format: "yyyy-MM-dd"} default null,
		"currency_buy": ndfApproveCurrencyBuy,
		"currency_sell": ndfApprovedCurrencySell,
		"transaction_rate": vars.fxDeal.settlementRate,
		"product_type":  if ((!isEmpty(ndfDealDate)) and (!isEmpty(vars.fxDeal.valueDate)) and (ndfDealDate as Date as String { format: "MM"} == (vars.fxDeal.valueDate as Date as String { format: "MM"})) and (ndfDealDate as Date as String { format: "YYYY"} == (vars.fxDeal.valueDate as Date as String { format: "YYYY"})) and (vars.fxDeal.valueDate as Date <= (ndfDealDate as Date + |P2D|))) "SPOT" else "FORWARD",
		"buy_amount": if(vars.fxDeal.direction == "Sell") vars.fxDeal.amount else null,
		"sell_amount": if(vars.fxDeal.direction == "Buy") vars.fxDeal.amount else null,
		"buy_account_no": if(vars.fxDeal.direction == "Sell") mapCurrencyAccount(ndfApproveCurrencyBuy) else (payload filter $.currency == ndfApproveCurrencyBuy)[0].account.glAccountNumber,
		"sell_account_no": if(vars.fxDeal.direction == "Buy") mapCurrencyAccount(ndfApprovedCurrencySell) else (payload filter $.currency == ndfApprovedCurrencySell)[0].account.glAccountNumber,
		"pricing_model": "GL-Deal",
		"market_data_set": "DEFAULT SET",
		"external_comments": null,
		"external_cparty_no": vars.fxDeal.integerId,
		"batch_id": vars.batchId,
		"created_on": now() as Date as String {format: "yyyy-MM-dd"}
	} else {}
)) filter (item) -> !isEmpty(item)