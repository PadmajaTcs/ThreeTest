/*
* 2024-06-18 Aurelia Cadar added mapping for PaymentTypeLabel field
*/
%dw 2.0
output application/json
---
{
    "records": payload.records,
    "tenant": payload.tenant,
    "duration": payload.duration,
    "data": payload.data map{
    "bankAccountId": $.bankAccountId,
    "paymentType": $.paymentType,
    "paymentTypeId": $.paymentTypeId,
    "accountName": $.AccountName,
    "accountNumber": $.AccountNumber,
    "bankBranch": $.BankBranch,
    "bankBranchId": $.BankBranchId,
    "branchName": $.BranchName,
    "country": $.Country,
    "countryAlpha2Code": $."ISO_3166-1_Alpha-2_Code",
    "countryAlpha3Code": $."ISO_3166-1_Alpha-3_Code",
    "currencyId": $.CurrencyId,
    "accountClosed": $.AccountClosed,
    "PaymentTypeLabel": $.PaymentTypeLabel
}
}