%dw 2.0
/*
 * 20250606 - Aurelia Cadar - created mapping file for email attachment
 * 20250718 - Aurelia Cadar - csv headers fix
 */
output application/csv quoteValues=true,header=true,separator=","
---
payload map {
	DEAL_NO: $.dealNo,
	DEALER_CODE: $.dealerCode,
	COMPANY_CODE: $.companyCode,
	CPARTY_CODE: $.cpartyCode,
	PORTFOLIO_CODE: $.portfolioCode,
	LIMIT_CODE: $.limitCode,
	DEAL_DATE: $.dealDate,
	DEAL_SUBTYPE: $.dealSubtype,
	VALUE_DATE: $.valueDate,
	CURRENCY_BUY: $.currencyBuy,
	CURRENCY_SELL: $.currencySell,
	TRANSACTION_RATE: $.transactionRate,
	PRODUCT_TYPE: $.productType,
	BUY_AMOUNT: $.buyAmount,
	SELL_AMOUNT: $.sellAmount,
	BUY_ACCOUNT_NO: $.buyAccountNo,
	SELL_ACCOUNT_NO: $.sellAccountNo,
	PRICING_MODEL: $.pricingModel,
	MARKET_DATA_SET: $.marketDataSet,
	EXTERNAL_COMMENTS: $.externalComments,
	EXTERNAL_CPARTY_NO: $.externalCpartyNo,
	INTERNAL_COMMENTS: $.internalComments,
	INTERNAL_TICKET_NO: $.internalTicketNo,
	BATCH_ID: $.batchId,
	LAST_UPDATE_DATE: $.createdOn,
	STATUS: $.status,
	ERROR_MESSAGE: $.errorMessage
}