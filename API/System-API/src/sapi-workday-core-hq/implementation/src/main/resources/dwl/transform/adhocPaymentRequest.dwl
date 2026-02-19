%dw 2.0
/*
* INT 166 - Mapping file request Adhoc Payment
* 20240402 - Marius Paraschiv + Mapping the payload to JSON Output
*/
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
fun adhocPayment(adhocPaymentRef) = (
    do {
        var commonAdhoc = {
            'wd:Company_Reference': {
                  'wd:ID' @('wd:type': 'Company_Reference_ID'): adhocPaymentRef.adhocPayment.companyReferenceId      
            },
            'wd:Bank_Account_Reference': {
                  'wd:ID' @('wd:type': 'Bank_Account_ID'): adhocPaymentRef.adhocPayment.bankAccountReferenceId
            },
            'wd:Currency_Reference': {
                  'wd:ID' @('wd:type': 'Currency_ID'): adhocPaymentRef.adhocPayment.currencyReferenceId
            },
            'wd:Payment_Date': adhocPaymentRef.adhocPayment.paymentDate,
            'wd:Payment_Type_Reference': {
                  'wd:ID' @('wd:type': 'Payment_Type_ID'): adhocPaymentRef.adhocPayment.paymentTypeReferenceId
            },
            'wd:Memo': adhocPaymentRef.adhocPayment.memo,
            'wd:Control_Total_Amount': adhocPaymentRef.adhocPayment.controlTotalAmount,
            'wd:Tax_Amount': adhocPaymentRef.adhocPayment.taxAmount,
            'wd:Freight_Amount': adhocPaymentRef.adhocPayment.freightAmount,
            'wd:Other_Charges': adhocPaymentRef.adhocPayment.otherCharges,
            'wd:Addenda_Lines_as_Text': adhocPaymentRef.adhocPayment.addendaLinesAsText,
            'wd:External_Reference_as_Text': adhocPaymentRef.adhocPayment.externalReferenceAsText
        }
        var addressRef = adhocPaymentRef.adhoc.addressData
        var addressData = {
            'wd:Address_Data': {
                'wd:Country_Reference': {
                    'wd:ID' @('wd:type': 'ISO_3166-1_Alpha-3_Code'): addressRef.countryReferenceId 
                },
                'wd:Address_Line_Data' @('wd:Type': 'ADDRESS_LINE_1', 'wd:Descriptor':'Address Line 1'): addressRef.addressLineData,
                'wd:Municipality': addressRef.municipality,
                'wd:Country_Region_Reference': {
                    'wd:ID' @('wd:type': 'Country_Region_ID'): addressRef.countryRegionReferenceId
                },
                'wd:Postal_Code': addressRef.postalCode,
                'wd:Usage_Data' @('wd:Public': '0'): {
                    'wd:Type_Data' @('wd:Primary': '1'): {
                        'wd:Type_Reference': {
                            'wd:ID' @('wd:type': 'Communication_Usage_Type_ID'): addressRef.usageData.communicationTypeId
                        }
                    },
                    'wd:Use_For_Reference': {
                        'wd:ID' @('wd:type': 'Communication_Usage_Behavior_ID'): addressRef.usageData.communicationBehaviorId    
                    }    
                }
            }
        }
        var bankAccountRef = adhocPaymentRef.adhoc.bankData
        var bankAccount = {
            'wd:Bank_Data': {
                'wd:Country_Reference': {
                    'wd:ID' @('wd:type': 'ISO_3166-1_Alpha-3_Code'): bankAccountRef.countryReferenceId   
                },
                'wd:Currency_Reference': {
                    'wd:ID' @('wd:type': 'Currency_ID'): bankAccountRef.currencyReferenceId    
                },
                'wd:Bank_Account_Type_Reference': {
                    'wd:ID' @('wd:type': 'Bank_Account_Type_Code'): bankAccountRef.bankAccountTypeReferenceId
                },
                'wd:Bank_Name': bankAccountRef.bankName,
                'wd:Routing_Transit_Number': bankAccountRef.routingTransitNumber,
                'wd:Bank_Account_Number': bankAccountRef.bankAccountNumber,
                'wd:IBAN': bankAccountRef.iban
            }
        }
          var refAdhoc = if (!isEmpty(adhocPaymentRef.employeeId) and adhocPaymentRef.employeeId != null)
          { 
              'wd:Payee_Reference': {
                  'wd:ID' @('wd:type': 'Employee_ID'): adhocPaymentRef.employeeId 
              } 
          }
      else if (!isEmpty(adhocPaymentRef.supplierId) and adhocPaymentRef.supplierId != null)
          { 
              'wd:Payee_Reference': {
                  'wd:ID' @('wd:type': 'Supplier_ID'): adhocPaymentRef.supplierId 
              }
          }
        else { 'wd:Create_new_Ad_hoc_Payee_Name': adhocPaymentRef.adhoc.newAdHocPayeeName } ++ addressData ++ bankAccount
     ---
    if (adhocPaymentRef != null)
    {
        env#Envelope @(
                'xmlns:wd': 'urn:com.workday/bsvc',
                'xmlns:wsse': 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd'
                ): 
        {
            'env:Header': {
            'wsse:Security' @('env:mustUnderstand': '1'): {
            'wsse:UsernameToken': {
                'wsse:Username': Mule::p('workday.adhocpayment.username'),
                'wsse:Password' @('Type': 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText'): Mule::p('secure::workday.adhocpayment.password')
            }
        }
    },
        'env:Body': {
            'wd:Submit_Ad_hoc_Payment_Request': {
                'wd:Ad_hoc_Payment_Data': commonAdhoc ++ {
                    'wd:Invoice_Line_Replacement_Data': adhocPaymentRef.invoiceLine map ((invoice, index) -> {
                        'wd:Line_Order': invoice.lineOrder,
                        'wd:Item_Description': invoice.itemDescription,
                        'wd:Spend_Category_Reference': {
                            'wd:ID' @('wd:type': 'Spend_Category_ID'): invoice.spendCategoryReferenceId
                        },
                        'wd:Accounting_Treatment_Reference': {
                            'wd:ID' @('wd:type': 'Accounting_Treatment_ID'): invoice.accountingTreatmentReferenceId
                        },
                        'wd:Trackable_Item': invoice.trackableItem,
                        'wd:Quantity': invoice.quantity,
                        'wd:Unit_Cost': invoice.unitCost,
                        'wd:Extended_Amount': invoice.extendedAmount,
                        'wd:Retention_Amount': invoice.retentionAmount,
                        'wd:Payment_Amount': invoice.paymentAmount,
                        'wd:Prepaid': invoice.prepaid,
                        'wd:Memo': invoice.memo,
                        'wd:Worktags_Reference': {
                            'wd:ID' @('wd:type': 'Region_Reference_ID'): invoice.worktagsReference[index].regionReferenceId 
                        },
                        'wd:Worktags_Reference': {
                            'wd:ID' @('wd:type': 'Cost_Center_Reference_ID'): invoice.worktagsReference[index].costCenterReferenceId 
                        },
                        'wd:Billable': invoice.billable
                    })
                } ++ refAdhoc 
            } 
        }
    }}

    else
        null
})

---
adhocPayment(payload)
