%dw 2.0
/*
 * 20250610 - Aurelia Cadar - created mapping file for email attachment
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
	DEAL_DATE: $.dealDate,
	DEAL_SUBTYPE: $.dealSubtype,
	PRODUCT_TYPE: $.productType,
	CURRENCY: $.currency,
	PRINCIPAL_AMOUNT: $.principalAmount,
	DAY_COUNT_BASIS: $.dayCountBasis,
	START_DATE: $.startDate,
	MATURITY_DATE: $.maturityDate,
	INITIAL_BASIS: $.initialBasis,
	INTEREST_RATE: $.interestRate,
	FIXED_UNTIL_DATE: $.fixedUntilDate,
	MATURE_SETTLEMENT_BASIS: $.matureSettlementBasis,
	INTEREST_DUE_ON_DATES: $.interestDueOnDates,
	PAYMENT_FREQUENCY: $.paymentFrequency,
	INTEREST_ROUNDING: $.interestRounding,
	INTEREST_INCLUDES: $.interestIncludes,
	COMPANY_ACCOUNT: $.companyAccount,
	PRICING_MODEL: $.pricingModel,
	MARKET_DATA_SET: $.marketDataSet,
	EXTERNAL_COMMENTS: $.externalComments,
	EXTERNAL_CPARTY_NO: $.externalCpartyNo,
	INTERNAL_COMMENTS: $.internalComments,
	INTERNAL_TICKET_NO: $.internalTicketNo,
	CREATED_ON: $.createdOn,
	BATCH_ID: $.batchId,
	LAST_UPDATE_DATE: $.lastUpdateDate,
	STATUS: $.status,
	ERROR_MESSAGE: $.errorMessage
}