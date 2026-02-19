%dw 2.0
output application/xml skipNullOn="everywhere"
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
/*
* Create Supplier Invoices Request workday body
* 2024-03-28 + Srinu K + Create workday Body
* 20240619 - Marius Paraschiv + Eliminate null elements from request
* 20240808 - Marius Paraschiv + Add new fields to mapping
* 20240812 - Marius Paraschiv + Update payment id based new requirement
*/
---
env#Envelope @("xmlns:wd": "urn:com.workday/bsvc", "xmlns:wsse": "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
    "env:Header": {
       "wsse:Security" @("env:mustUnderstand":"1"): {
           "wsse:UsernameToken": {
               "wsse:Username": Mule::p('workday.supplierInvoices.username'),
               "wsse:Password" @("Type":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): Mule::p('secure::workday.supplierInvoices.password')
           }
       }
   },
    "env:Body": { 
        "wd:Submit_Supplier_Invoice_Request":{
            "wd:Supplier_Invoice_Data": {
                "wd:Submit": 1,
                "wd:Locked_in_Workday": 0,
                "wd:Invoice_Number": payload.invoiceNumber,
                "wd:Invoice_Accounting_Date": payload.invoiceAccountingDate,
                "wd:Company_Reference": {
                    "wd:ID" @("wd:type": "Company_Reference_ID"): payload.companyReferenceId
                },
                "wd:Currency_Reference": {
                    "wd:ID" @("wd:type": "Currency_ID"): payload.currencyId
                },
                "wd:Supplier_Reference": {
                    "wd:ID" @("wd:type":"Supplier_ID"): payload.supplierId
                },
                "wd:Supplier_Connection_Reference": {
                    "wd:ID" @("wd:type": "Supplier_Connection_ID"): payload.supplierConnectionId
                },
                "wd:Override_Payment_Type_Reference": if(!isBlank(payload.paymentTypeId)) {                        
                    "wd:ID" @("wd:type": "Payment_Type_ID"): payload.paymentTypeId
                } else {}, 
                "wd:Invoice_Date": payload.invoiceDate,
                "wd:Control_Amount_Total": payload.controlAmountTotal,
                "wd:Suppliers_Invoice_Number":payload.suppliersInvoiceNumber,
                "wd:Memo": payload.memo,
                "wd:Payment_Terms_Reference": {
                    "wd:ID" @("wd:type": "Payment_Terms_ID"): payload.paymentTermsId
                },
                "wd:Attachment_Data" @("wd:Filename": payload.fileName, "wd:Content_Type": "text/plain","wd:Compressed": 0) : {
                    "wd:File_Content": payload.fileContent
                },
                "wd:Invoice_Line_Replacement_Data": payload.lines map {
                    "wd:Line_Order": $.lineOrder,
                    "wd:Item_Description": $.itemDescription,
                    ("wd:Purchase_Order_Line_Reference": {
                        "wd:ID" @("wd:type": "Purchase_Order_Line_ID"): $.purchaseOrderLineId
                    }) if !isEmpty($.purchaseOrderLineId),
                    "wd:Spend_Category_Reference": {
                        "wd:ID" @("wd:type":"Spend_Category_ID"): $.spendCategoryId
                    },
                    "wd:Extended_Amount": $.extendedAmount,
                    "wd:Budget_Date": $.budgetDate,
                    "wd:Worktags_Reference": {
                        "wd:ID" @("wd:type": "Project_ID"): $.projectId
                    },
                    "wd:Worktags_Reference": {
                        "wd:ID" @("wd:type": "Organization_Reference_ID"): $.workplanTaskId
                    },
                    "wd:Worktags_Reference": {
                        "wd:ID" @("wd:type": "Custom_Worktag_3_ID"): $.purposeCodeId
                    },
                    "wd:Worktags_Reference": {
                        "wd:ID" @("wd:type": "Grant_ID"): $.grantId
                    }
                }
            }
        }
    }
}