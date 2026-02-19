%dw 2.0
/*
 * 20250716 - Jagath Vasarla - Initial draft for INT1041
 * 20250805 - Jagath Vasarla - Updated Supplier_Connection_Line logic
 * 20250806 - Jagath Vasarla - Updated payment terms and Supplier Reference logic
 * 20250813 - Jagath Vasarla - skip empty values to workday
 * 20250813 - Jagath Vasarla - Update Supplier_Connection_ID and Name mapping
 */
ns wd urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/
output application/xml skipNullOn="everywhere"
---
{
  env#"Envelope" @("xmlns:xsd":"http://www.w3.org/2001/XMLSchema", "xmlns:wsse":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
    env#"Header":{
          "wsse:Security" @("env:mustUnderstand":"1"):{
              "wsse:UsernameToken":{
                  "wsse:Username": p("workday.suppliers.username"),
                  "wsse:Password" @("Type":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): ""
              }
          }
      },
    env#"Body": {
      wd#"Submit_Remit_To_Supplier_Connection_Request" @("wd:version":"v44.0"): {
        "wd:Business_Process_Parameters": {
          "wd:Auto_Complete": true
        },
        "wd:Supplier_Connection_Data": {
          "wd:Supplier_Reference_ID": vars.requestPayload.vendorId,
          "wd:Supplier_ID": vars.requestPayload.vendorNum,
          "wd:Supplier_Connection_Line": flatten((vars.requestPayload.address distinctBy ($)) map (addressData) ->  {
            "wd:Supplier_Connection_ID": addressData.vendorSiteId,
            "wd:Supplier_Connection_Name": addressData.vendorSiteCode,
            "wd:Remit_To_Supplier_Reference": {
              "wd:ID" @("wd:type":"Supplier_ID"): vars.requestPayload.vendorNum
            },
            "wd:Remit_to_Supplier_Connection_Status_Data": {
              "wd:Remit_to_Connection_Status_Reference": {
                "wd:ID" @("wd:type":"Business_Entity_Status_Value_ID"): if(addressData.siteInActive == "N") "ACTIVE" else "INACTIVE"
              }
            },
            "wd:Default_Payment_Type_Reference": {
              "wd:ID" @("wd:type":"Payment_Type_ID"): "Manual"
            },
            "wd:Accepted_Payment_Type_Reference" : {
              "wd:ID" @("wd:type":"Payment_Type_ID"): "Manual"
            },
            "wd:Is_Default": false,
            "wd:Default_Payment_Terms_Reference": {
              "wd:ID" @("wd:type":"Payment_Terms_ID"): addressData.termsId
            }
          })
        }
      }
    }
  }
}