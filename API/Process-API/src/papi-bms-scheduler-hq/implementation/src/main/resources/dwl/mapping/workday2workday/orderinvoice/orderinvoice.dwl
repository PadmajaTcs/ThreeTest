%dw 2.0
/*
* INT 329 - Create order invoice request body
* 20240617 - Marius Paraschiv + Mapping the payload to JSON Output
* 20240704 - Marius Paraschiv + Update fields in conformity with invoice
* 20240808 - Marius Paraschiv + Add new field for mapping order
* 20240815 - Marius Paraschiv + Update field in conformity with requirement
*/
import * from dw::core::Strings
output application/json skipNullOn="everywhere"

ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc

fun orderPurchase(orderRef) = (
    do {
        var order = orderRef.env#Envelope.env#Body.wd#Get_Purchase_Orders_Response.wd#Response_Data.*Purchase_Order
        fun valueKey(nameValue) = nameValue map ((vName, index) -> 
            (vName mapObject (value, key, index) -> {
                (value.@.'type') : value
            })
        )
        fun itemAcc(itemsObj) = itemsObj reduce (items, values) -> values ++ items
    ---
    if (orderRef != null)
    {
        data: order filter ($.Purchase_Order_Data.Invoice_Status_Reference == null) map (entity, indexOf) -> {       
            status: itemAcc(valuesOf({(valueKey(entity.Purchase_Order_Data.*Purchase_Order_Document_Status_Reference))} - 'WID' - 'Organization_Reference_ID')),
            submit: 1 as String,
            lockedInWorkday: 0 as String,
            invoiceNumber: (itemAcc(valuesOf({(valueKey(entity.*Purchase_Order_Reference))} - 'WID' - 'Document_Number' - 'Purchase_Order_Reference_ID'))),
            orderNumber: substringAfterLast(itemAcc(valuesOf({(valueKey(entity.*Purchase_Order_Reference))} - 'WID' - 'Document_Number' - 'Purchase_Order_Reference_ID')), '_'),
            invoiceAccountingDate: now(),
            companyReferenceId: itemAcc(valuesOf({(valueKey(entity.Purchase_Order_Data.*Company_Reference))} - 'WID' - 'Organization_Reference_ID')),
            currencyId: itemAcc(valuesOf({(valueKey(entity.Purchase_Order_Data.*Currency_Reference))} - 'WID' - 'Currency_Numeric_Code')),
            supplierId: itemAcc(valuesOf({(valueKey(entity.Purchase_Order_Data.*Supplier_Reference))} - 'WID' - 'Supplier_Reference_ID')),
            invoiceDate: now(),
            controlAmountTotal: entity.Purchase_Order_Data.*Service_Line_Data.*Extended_Amount reduce ($$ + $),
            suppliersInvoiceNumber: entity.Purchase_Order_Data.Purchase_Order_ID,
            memo: entity.Purchase_Order_Data.Memo,
            paymentTermsId: itemAcc(valuesOf({(valueKey(entity.Purchase_Order_Data.*Payment_Terms_Reference))} - 'WID')),
            fileName: 'NA',
            fileContent: 'NA',
            lines: entity.Purchase_Order_Data.*Service_Line_Data map ((items, indexOfs) -> {
                lineOrder: (indexOfs + 1) as String,
                itemDescription: items.Description,
                purchaseOrderLineId: items.Service_Order_Line_ID as String,
                spendCategoryId: itemAcc(valuesOf({(valueKey(items.*Resource_Category_Reference))} - 'WID')),
                extendedAmount: items.Extended_Amount,
                budgetDate: items.Budget_Date,           
                projectId: itemAcc(valuesOf({(valueKey(items.*Worktags_Reference) filter (!isBlank($.Project_ID)) map {
                        id: $.Project_ID
                    })}
                )),
                workplanTaskId: valuesOf({(valueKey(items.*Worktags_Reference) filter (!isBlank($.Custom_Organization_Reference_ID) and ($.Custom_Organization_Reference_ID startsWith 'WT_')) map {
                        id: $.Custom_Organization_Reference_ID
                    })} 
                )[0],
                topTaskId: valuesOf({(valueKey(items.*Worktags_Reference) filter (!isBlank($.Custom_Organization_Reference_ID) and ($.Custom_Organization_Reference_ID startsWith 'TT_')) map {
                        id: $.Custom_Organization_Reference_ID
                    })} 
                )[0],
                grantId: itemAcc(valuesOf({(valueKey(items.*Worktags_Reference) filter (!isBlank($.Grant_ID)) map {
                        id: $.Grant_ID
                    })} 
                )),
                purposeCodeId: itemAcc(valuesOf(
                    {(valueKey(items.*Worktags_Reference) filter (!isBlank($.Custom_Worktag_3_ID)) map {
                        id: $.Custom_Worktag_3_ID
                    })} 
                ))
            })
        }
    }
    else
        null
})
---
orderPurchase(vars.purchaseOrder).data filter ($.status == 'ISSUED') map ($) - 'status'

