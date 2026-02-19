%dw 2.0
/*
 * 20250609 - Aurelia Cadar - created mapping file for email attachment
 * 20250718 - Aurelia Cadar - csv headers fix
 */
output application/csv quoteValues=true,header=true,separator=","
---
payload map {
	DEALER_CODE: $.dealerCode,
	COMPANY_CODE: $.companyCode,
	DEAL_DATE: $.dealDate,
	TRANSFER_DATE: $.transferDate,
	FROM_BANK_CODE: $.fromBankCode,
	FROM_ACCOUNT_NAME: $.fromAccountName,
	PORTFOLIO: $.portfolio,
	PRODUCT_TYPE: $.productType,
	COMMENTS: $.comments,
	PAY_AMOUNT: $.payAmount,
	TO_BANK_CODE: $.toBankCode,
	TO_ACCOUNT_NAME: $.toAccountName,
	created_on: $.createdOn,
	BATCH_ID: $.batchId,
	TRANSACTION_NUM: $.transactionNum,
	LAST_UPDATE_DATE: $.lastUpdateDate,
	STATUS: $.status,
	ERROR_MESSAGE: $.errorMessage
} ++ vars.errorRecords