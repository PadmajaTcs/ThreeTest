%dw 2.0
output application/xml
/*
* INT 98 - Mapping file request Adhoc Bank Transaction
*/
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
fun adhocBankTransaction(transactionRef) = (
    do {
        var transactionLineRef = 'wd:Transaction_Line_Replacement_Data': transactionRef.transactionLine map (entry, index) -> {      
            'wd:Line_Order': entry.lineOrder,
            'wd:Intercompany_Affiliate_Reference': {
                'wd:ID' @('wd:type': 'Company_Reference_ID'): entry.intercompanyAffiliateId,
            },
            'wd:Revenue_Category_Reference': {
                'wd:ID' @('wd:type': 'Revenue_Category_ID'): entry.revenueCategoryId,
            },        
            'wd:Ledger_Account_Reference': {
                'wd:ID' @(
                    'wd:parent_type': 'Account_Set_ID',
                    'wd:parent_id': 'WHO_Child',
                    'wd:type': 'Ledger_Account_ID'): entry.ledgerAccountId,
            },        
            'wd:Line_Amount': entry.lineAmount,
            'wd:Line_Memo': entry.lineMemo,
            'wd:Worktags_Reference': {
                'wd:ID' @('wd:type': 'Region_Reference_ID'): entry.worktagsReference[index].regionReferenceId 
            },
            'wd:Worktags_Reference': {
                'wd:ID' @('wd:type': 'Cost_Center_Reference_ID'): entry.worktagsReference[index].costCenterReferenceId 
            }            
        }
      var refTransaction = if (!isBlank(transactionRef.withdrawal)) { 
            'wd:Withdrawal': transactionRef.withdrawal
        }
        else {
            'wd:Deposit': transactionRef.deposit
        }
     ---
    if (transactionRef != null)
    {
        env#Envelope @(
                'xmlns:xsd': 'http://www.w3.org/2001/XMLSchema',
                'xmlns:wsse': 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd'
                ): 
            {
                'env:Header': {
                'wsse:Security' @('env:mustUnderstand': '1'): {
                'wsse:UsernameToken': {
                    'wsse:Username': Mule::p('workday.adhocbanktransaction.username'),
                    'wsse:Password' @('Type': 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText'): Mule::p('secure::workday.adhocbanktransaction.password')
                }
            }
        },
        'env:Body': 
            'wd:Submit_Ad_hoc_Bank_Transaction_Request' @('xmlns:wd': 'urn:com.workday/bsvc',
                'wd:version': 'v41.1'
            ): {
                'wd:Ad_hoc_Bank_Transaction_Data': {
                    'wd:Submit': true,
                    'wd:Transaction_Date': transactionRef.transactionDate,
                    'wd:Transaction_Memo': transactionRef.transactionMemo,
                    'wd:Company_Reference': {
                        'wd:ID' @('wd:type': 'Company_Reference_ID'): transactionRef.companyId
                    },
                    'wd:Bank_Account_Reference': {
                        'wd:ID' @('wd:type': 'Bank_Account_ID'): transactionRef.bankAccountId
                    },         
                    'wd:Currency_Reference': {
                        'wd:ID' @('wd:type': 'Currency_ID'): transactionRef.currencyId
                    },   
                    'wd:Transaction_Amount': transactionRef.transactionLine.lineAmount reduce ($$ + $),
                    'wd:Ad_hoc_Bank_Transaction_Purpose_Reference': {
                        'wd:ID' @('wd:type': 'Ad_hoc_Bank_Transaction_Purpose_ID'): transactionRef.adHocBankTransactionPurposeId
                    },   
                    'wd:Transaction_ID': transactionRef.transactionId,
                    'wd:External_Reference': transactionRef.externalReference,
                    'wd:Journal_Source_Reference': {
                        'wd:ID' @('wd:type': 'Journal_Source_ID'): 'Ad_Hoc_Bank_Transaction'
                    },               
                    'wd:Remove_Bank_Account_Worktag_on_Offset': transactionRef.removeBankAccountWorktagOnOffset,
                    'wd:Eliminate_FX_Gain_Loss': transactionRef.eliminateFxGainLoss
            } ++ refTransaction ++ transactionLineRef
        }} 
    }
    else
        null
})

---
adhocBankTransaction(payload)
