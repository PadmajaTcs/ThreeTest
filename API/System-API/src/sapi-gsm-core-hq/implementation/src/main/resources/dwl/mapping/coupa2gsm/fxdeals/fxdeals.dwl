%dw 2.0
output application/java
---
/*
 * 2025-06-03 Aurelia Cadar - created mapping from Coupa to GSM file
 * File: /sapi-gsm-core-hq/src/main/resources/dwl/mapping/coupa2gsm/fxdeals/fxdeals.dwl
 * Query: /sapi-gsm-core-hq/src/main/resources/queries/fxdeals/fxdeals-insert.sql
 */
payload map {
	dealer_code: $.DEALER_CODE,
  	company_code: $.company_code,
  	cparty_code: $.CPARTY_CODE,
    portfolio_code: $.PORTFOLIO_CODE,
    limit_code: $.LIMIT_CODE,
    deal_date: $.DEAL_DATE,
    deal_subtype: $.DEAL_SUBTYPE,
  	value_date: $.VALUE_DATE,
    currency_buy: $.CURRENCY_BUY,
    currency_sell: $.CURRENCY_SELL,
    transaction_rate: $.TRANSACTION_RATE,
    product_type: $.PRODUCT_TYPE,
    buy_amount: $.BUY_AMOUNT,
    sell_amount: $.SELL_AMOUNT,
    buy_account_no: $.BUY_ACCOUNT_NO,
    sell_account_no: $.SELL_ACCOUNT_NO,
    pricing_model: $.PRICING_MODEL,
    market_data_set: $.MARKET_DATA_SET,
    external_comments: $.EXTERNAL_COMMENTS,
    external_cparty_no: $.EXTERNAL_CPARTY_NO,
    batch_id: vars.eventQueryParams.batchId,
    created_on: $.CREATED_ON
}