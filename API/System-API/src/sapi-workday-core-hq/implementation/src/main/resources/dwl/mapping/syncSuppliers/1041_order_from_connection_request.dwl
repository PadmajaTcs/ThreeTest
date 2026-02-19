%dw 2.0
/*
 * 20250716 - Jagath Vasarla - Initial draft for INT1041
 * 20250805 - Jagath Vasarla - Updated Supplier_Connection_Line_Data logic
 * 20250813 - Jagath Vasarla - skip empty values to workday
 * 20250813 - Jagath Vasarla - remove Supplier_Reference_ID
 * 20250819 - Jagath Vasarla - Added Remit_To_Supplier_Connection_Reference Attribute
 * 20250829 - Jagath Vasarla - Updated Remit_To_Supplier_Connection_Reference Attribute
 */
ns wd urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/

output application/xml skipNullOn="everywhere"
---
{
    env#"Envelope" @("xmlns:wd":"urn:com.workday/bsvc", "xmlns:wsse":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
      env#"Header":{
          "wsse:Security" @("env:mustUnderstand":"1"):{
              "wsse:UsernameToken":{
                  "wsse:Username": p("workday.suppliers.username"),
                  "wsse:Password" @("Type":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): ""
              }
          }
      },
    env#"Body": {
      "wd:Submit_Order_From_Supplier_Connection_Request" @("xmlns:wd":"urn:com.workday/bsvc","wd:version":"v44.0"): {
        "wd:Supplier_Reference": {
          "wd:ID" @("wd:type":"Supplier_Reference_ID"): vars.requestPayload.vendorId
        },
        "wd:Business_Process_Parameters": {
          "wd:Auto_Complete": true
        },
        "wd:Supplier_Connection_Data": {
          "wd:Supplier_Connection_Line_Data": flatten((vars.requestPayload.address distinctBy ($)) map (addressData) -> {
            "wd:Supplier_Connection_ID": addressData.vendorSiteId,
            "wd:Supplier_Connection_Name": addressData.vendorSiteCode,
            "wd:Purchase_Order_Issue_Option_Reference": {
              "wd:ID" @("wd:type":"Purchase_Order_Issue_Option_ID"): "EMAIL"
            },
            ("wd:Default_PO_Issue_Email_Data": {
              "wd:Email_Address": (addressData.emails.emailAddress)[0]
            }) if(!(addressData.siteInActive == "Y" or addressData.siteHoldAllPayFlag == "Y")),
            ("wd:Remit_To_Supplier_Connection_Reference":{
            	"wd:ID" @("wd:type":"Supplier_Connection_ID"): addressData.vendorSiteId
            }) if(!(addressData.siteInActive == "Y" or addressData.siteHoldAllPayFlag == "Y")),
            "wd:Is_Default": false,
            "wd:Is_Inactive": if( addressData.siteInActive == "Y" or addressData.siteHoldAllPayFlag == "Y") true else false,
            "wd:Memo": addressData.currencyCode,
            "wd:Order_From_Address_Reference_Reference":{
                "wd:ID" @("wd:type":"Address_ID"): addressData.addressId
            }
          }
          )
        }
      }
    }
  }
}