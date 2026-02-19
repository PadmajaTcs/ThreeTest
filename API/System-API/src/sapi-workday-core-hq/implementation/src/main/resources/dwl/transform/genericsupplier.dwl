%dw 2.0
output application/json

/*
* INT 140 - Mapping file Generic Supplier
* 20240402 - Marius Paraschiv + Mapping the payload to JSON Output
* 20240405 - Marius Paraschiv + Add field countryAlpha2Code
* 20240521 - Jerome Carton - added parentSupplier and supplierChildren
*/

import * from dw::core::Strings
import * from dw::core::Objects
ns wd urn:com.workday.report/INT140_Workday_Generic_Supplier_Outbound

fun xmlToJsonGenericSupplier(genericSuplierRef) = (
    do {
        fun namespaceToValueObj(nameValue) =  ({
            'input': nameValue mapObject ((value, key, index) -> {
                (value.@.'type') : value
            })
        }).'input'

        fun namespaceToValueArr(nameValue) = nameValue map ((item, index) -> 
            (item mapObject (value, key, index) -> {
                (value.@.'type') : value
            })
        )
        fun updateKeyObj(keyObjRef) = keyObjRef mapObject ((value, key, index) -> {
                (lower(key)): value
            }
        )
    ---
    if (genericSuplierRef != null)
    {
        reportEntry: genericSuplierRef.wd#Report_Data.*wd#Report_Entry default [] map (itemRef, indexRef) ->  {
            supplier: updateKeyObj(namespaceToValueObj(itemRef.Supplier default {}) - 'Supplier_Reference_ID') 
              ++ {
                  supplierName: itemRef.Supplier_Name,
            }
              ++ updateKeyObj(namespaceToValueObj(itemRef.Supplier_Category default {}) - 'WID')
              ++ updateKeyObj(namespaceToValueObj(itemRef.Supplier_Group default {}) - 'WID') 
              ++ updateKeyObj(namespaceToValueObj(itemRef.Supplier_Status default {}) - 'WID')
              ++ contactsForSupplierGroup: itemRef.*Supplier_Contacts_for_Supplier_group default [],
            lastUpdatedDateTime: itemRef.Last_Updated_Date_Time,
            lastFunctionallyUpdated: itemRef.Last_Functionally_Updated,
            address: {
                allAddressesGroup: itemRef.*All_Addresses_group map (item, index) -> {
                    addressWid: item.Address.ID,
                    addressFormattedLine1: item.'Address_-_Formatted_Line_1',
                    addressFormattedLine2: item.'Address_-_Formatted_Line_2',
                    addressFormattedLine3: item.'Address_-_Formatted_Line_3',
                    addressFormattedLine4: item.'Address_-_Formatted_Line_4',
                    city: item.city,
                    countryAlpha3Code: valuesOf({(namespaceToValueArr(item.*country))} - 'WID' - 'ISO_3166-1_Alpha-2_Code' - 'ISO_3166-1_Numeric-3_Code') reduce (item, accumulator) -> accumulator ++ item,
                    countryAlpha2Code: valuesOf({(namespaceToValueArr(item.*country))} - 'WID' - 'ISO_3166-1_Alpha-3_Code' - 'ISO_3166-1_Numeric-3_Code') reduce (item, accumulator) -> accumulator ++ item,
                    postalCode: item.Postal_Code,
                    isPrimary: item.Is_Primary,
                    addressUsageType: valuesOf({(namespaceToValueArr(item.*Usage_Type))} - 'WID') reduce (item, accumulator) -> accumulator ++ item
                } default [],
                allEmailAddressesGroup: itemRef.*All_Email_Addresses_group map (item, index)-> {
                    emailAddress: item.emailAddress,
                    emailUsageType: valuesOf({(namespaceToValueArr(item.*Usage_Type))} - 'WID') reduce (item, accumulator) -> accumulator ++ item
                } default []
            },
            phoneNumbers: itemRef.*All_Phone_Numbers_group map (item, index)-> {
                formattedPhoneNumber: item.Formatted_Phone_Number,
                phoneUsageType: valuesOf({(namespaceToValueArr(item.*Usage_Type ))} - 'WID') reduce (item, accumulator) -> accumulator ++ item
            } default [],         
            defaultPaymentTermsId: valuesOf(namespaceToValueObj(itemRef.Default_Payment_Terms default {}) - 'WID') reduce (item, accumulator) -> accumulator ++ item,
            invoiceExcludeOverride: {
                excludedFromSupplierInvoiceDiscount: (itemRef.*Excluded_from_Supplier_Invoice_Discount map (item, index)-> {
                    wid: item.ID
                }) default [],
                overrideSupplierInvoiceDiscountExclusions: (itemRef.*Override_Supplier_Invoice_Discount_Exclusions map (item, index)-> {
                    wid: item.ID
                }) default [],
            },
            paymentTypes: {
                paymentTypesAccepted: (namespaceToValueArr(itemRef.*Payment_Types_Accepted) map ((item, index) -> {
                    paymentTypeId: item.Payment_Type_ID
                })) default [],   
                defaultPaymentTypeId: valuesOf(namespaceToValueObj(itemRef.Default_Payment_Type default {}) - 'WID') reduce (item, accumulator) -> accumulator ++ item,
                alwaysSeparatePayments: itemRef.Always_Separate_Payments,
            },
            doNotPayDuringBankAccountUpdates: itemRef.Do_not_pay_during_Bank_Account_updates,
            defaultCurrencyId: valuesOf(namespaceToValueObj(itemRef.Default_Currency default {}) - 'Currency_ID' - 'Currency_Numeric_Code') reduce (item, accumulator) -> accumulator ++ item,
            settlementBankAccountsGroup: itemRef.*Settlement_Bank_Accounts_group map (item, index)-> {
                bankName: item.Bank_Name,
                accountType: namespaceToValueArr(item.*Account_Type) map ((item, index) -> {
                    bankAccountTypeCode: item.Bank_Account_Type_Code
                }) reduce (item, accumulator) -> accumulator ++ item,
                accountNumberMasked: item.Account_Number_Masked,
                inactive: item.Inactive
            } default [],
            orderRemitConnection: {
                allOrderFromSupplierConnectionsGroup: itemRef.*'All_Order-From_Supplier_Connections_group' map (item, index)-> {
                    supplierConnectionName: item.Supplier_Connection_Name,
                    referenceId: item.referenceID,
                    shippingMethodId: valuesOf(namespaceToValueObj(item.'Order-From_Shipping_Method' default {})- 'WID') reduce (item, accumulator) -> accumulator ++ item,
                    shippingTermsId: valuesOf(namespaceToValueObj(item.'Order-From_Shipping_Terms' default {})- 'WID') reduce (item, accumulator) -> accumulator ++ item,
                    purchaseOrderIssueOptionId: valuesOf(namespaceToValueObj(item.'Order-From_PO_Issue_Option' default {})- 'WID') reduce (item, accumulator) -> accumulator ++ item,
                    orderFromAddress: item.'Order-From_Address'
                } default [],
                allRemitToSupplierConnectionsGroup: itemRef.*'All_Remit-To_Supplier_Connections_group' map (item, index)-> {
                    supplierConnectionName: item.Supplier_Connection_Name,
                    referenceId: item.referenceID,
                    paymentTypeId: valuesOf(namespaceToValueObj(item.'Acceptable_Payment_Types' default {})- 'WID') reduce (item, accumulator) -> accumulator ++ item,
                    defaultPaymentTypeId: valuesOf(namespaceToValueObj(item.'Default_Payment_Type' default {})- 'WID') reduce (item, accumulator) -> accumulator ++ item,
                    "remitToBankAccount": valuesOf({(namespaceToValueArr(item.*'Remit-To_Bank_Account'))} - 'WID' distinctBy $) reduce (item, accumulator) -> accumulator ++ item,
                    paymentTermsId: valuesOf(namespaceToValueObj(item.'Remit-To_Connection_Payment_Terms' default {})- 'WID') reduce (item, accumulator) -> accumulator ++ item,
                    remitToAddress: item.'Remit-To_Address'.ID
                }  default [],
            },
            parentSupplier: namespaceToValueArr(itemRef.*Parent_Supplier default []),
            supplierChildren: namespaceToValueArr(itemRef.*Supplier_Children default []),
            defaultPoIssueEmail: itemRef.'Default_PO_Issue_Email'.ID,
            disableChangeOrder: itemRef.Disable_Change_Order
        }
    }
    else
        null
})

fun mappingObject(data) =  if((data is Object) == false) data else
data mapObject ((value, key, index) -> 
    value match {
        case value is Object -> (camelize(key)) :  mappingObject(value)
        case value is Array -> (camelize(key)) : value map (mappingObject($))
        else -> (camelize(key)) : value
    }
)

---
mappingObject(xmlToJsonGenericSupplier(payload)).reportEntry