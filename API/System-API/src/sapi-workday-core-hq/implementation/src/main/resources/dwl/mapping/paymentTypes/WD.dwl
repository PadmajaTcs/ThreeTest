/*
* 2024-06-18 Aurelia Cadar added mapping for PaymentTypeLabel field
* 2024-06-24 Aurelia Cadar updated mapping for PaymentTypeLabel field
* 2024-07-22 Aurelia Cadar updated mappping for UNDP case in PaymentTypeLabel field
*/
%dw 2.0
import * from dw::core::Strings
fun mapPaymentMethod(paymentTypeId) = 
    if(paymentTypeId contains "BKL") "WR"
    else if(paymentTypeId contains "UNDP") "UNDP"
    else if(paymentTypeId contains "CSHV") "CASH"
    else null
    
fun mapPaymentTypeLabel(item) = 
    if(!isEmpty(mapPaymentMethod(item.Payment_Type.*ID filter ($.@'type' == "Payment_Type_ID") joinBy "" default null))) 
    (mapPaymentMethod(item.Payment_Type.*ID filter ($.@'type' == "Payment_Type_ID") joinBy "" default null) ++ "/" ++ 
    	(if(mapPaymentMethod(item.Payment_Type.*ID filter ($.@'type' == "Payment_Type_ID") joinBy "" default null) == "UNDP") substring(item.Payment_Type.*ID filter ($.@'type' == "Payment_Type_ID") joinBy "" default null, 0, 2) else substring(item.Account_Name default null,3,5)) ++ 
    	"/" ++ (item.*Bank_Account.Country.@Descriptor joinBy "" default null) ++ "/" ++ (item.*Bank_Account.Currency.*ID filter ($.@'type' == "Currency_ID") joinBy "" default null)) 
    else null
    
output application/json
---
payload.Report_Data.*Report_Entry map(item,index)->{
    "ID": item.Bank_Account.*ID filter ($.@'type' == "WID") joinBy "" default null,
    "bankAccountId": item.Bank_Account.*ID filter ($.@'type' == "Bank_Account_ID") joinBy "" default null,
    "paymentType": item.Payment_Type.@Descriptor default null,
    "paymentTypeId": item.Payment_Type.*ID filter ($.@'type' == "Payment_Type_ID") joinBy "" default null,
    "AccountName": item.Account_Name default null,
    "AccountNumber": item.*Bank_Account.Account_Number joinBy "" default null,
    "BankBranch": item.*Bank_Account.Bank_Branch.@Descriptor joinBy "" default null,
    "BankBranchId": item.*Bank_Account.Bank_Branch.*ID filter ($.@'type' == "Bank_Branch_ID") joinBy "" default null,
    "BranchName": item.*Bank_Account.Branch_Name joinBy "" default null,
    "Country": item.*Bank_Account.Country.@Descriptor joinBy "" default null,
    "ISO_3166-1_Alpha-2_Code": item.*Bank_Account.Country.*ID filter ($.@'type' == "ISO_3166-1_Alpha-2_Code") joinBy "" default null,
    "ISO_3166-1_Alpha-3_Code": item.*Bank_Account.Country.*ID filter ($.@'type' == "ISO_3166-1_Alpha-3_Code") joinBy "" default null,
    "Currency": item.*Bank_Account.Currency.@Descriptor joinBy "" default null,
    "CurrencyId": item.*Bank_Account.Currency.*ID filter ($.@'type' == "Currency_ID") joinBy "" default null,
    "AccountClosed": item.*Bank_Account.Account_Closed joinBy "" default null,
	"PaymentTypeLabel": mapPaymentTypeLabel(item)

}