%dw 2.0
/*
 * 20250716 - Jagath Vasarla - Initial draft for INT1041
 * 20250804 - Jagath Vasarla - Updated region and business_entity_name attributes
 * 20250805 - Jagath Vasarla - Updated Subregion_Data, Country_Region_Reference and Submunicipality_Data attributes 
 * 20250813 - Jagath Vasarla - skip empty values to workday
 * 20250814 - Jagath Vasarla - Added Purchase_Order_Issue_Option_Reference attribute
 * 20250818 - Jagath Vasarla - Update siteinactive logic
 * 20250818 - Jagath Vasarla - Updated Payment_Terms_Reference value
 * 20250818 - Jagath Vasarla - Added Default_PO_Issue_Email_Data attribute
 * 20250821 - Jagath Vasarla - Added Business_Entity_Name Attribute
 * 20250826 - Jagath Vasarla - Added Do_Not_Replace_All Element for Address
 * 20250908 - Snehith Pabba - Updated logic for emails based on new flags change
 * 20250910 - Snehith Pabba - Updated Email logic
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
      "wd:Submit_Supplier_Request" @("xmlns:wd":"urn:com.workday/bsvc", "wd:version":"v44.0"): {
        "wd:Business_Process_Parameters": {
          "wd:Auto_Complete": "1"
        },
        "wd:Supplier_Data": {
          "wd:Supplier_ID": vars.requestPayload.vendorNum,
          "wd:Supplier_Reference_ID": vars.requestPayload.vendorId,
          "wd:Supplier_Name": vars.requestPayload.vendorName,
          "wd:Purchase_Order_Issue_Option_Reference": {
              "wd:ID" @("wd:type":"Purchase_Order_Issue_Option_ID"): "EMAIL"
           },
           "wd:Default_PO_Issue_Email_WWS_Widget_Data":{
               "wd:Default_PO_Issue_Email_Data":{
                   "wd:Email_Address":"undelivered-issue@who.int"
               }
           },
          "wd:Supplier_Status_Data": {
            "wd:Status_Reference": {
              "wd:ID" @("wd:type":"Business_Entity_Status_Value_ID"): vars.requestPayload.supplierStatus
            }
          },
          "wd:Supplier_Category_Reference": {
            "wd:ID" @("wd:type":"Supplier_Category_ID"): vars.requestPayload.vendorTypeLookupCode

          },
          "wd:Payment_Types_Accepted_Reference": {
            "wd:ID" @("wd:type":"Payment_Type_ID"): "Manual"
          },
          "wd:Default_Payment_Type_Reference": {
            "wd:ID" @("wd:type":"Payment_Type_ID"): "Manual"
          },
          "wd:Payment_Terms_Reference": {
            "wd:ID" @("wd:type":"Payment_Terms_ID"): "10000"
          },
          "wd:Business_Entity_Data": {
          	"wd:Business_Entity_Name": vars.requestPayload.vendorName,
            "wd:Contact_Data": {
      "wd:Address_Data" @("wd:Do_Not_Replace_All":"true"): ((vars.requestPayload.address distinctBy ($)) map (addresData) ->
              {
                "wd:Country_Reference": {
                  "wd:ID" @("wd:type":"ISO_3166-1_Alpha-2_Code"): addresData.countryCode
                    },
                "wd:Address_Line_Data" @("wd:Type":"ADDRESS_LINE_1"): addresData.addressLine1,
                "wd:Address_Line_Data" @("wd:Type":"ADDRESS_LINE_2"): addresData.addressLine2,
                "wd:Municipality": addresData.city,
                "wd:Postal_Code": addresData.zip,
                "wd:Country_Region_Reference":addresData.region,
                "wd:Subregion_Data": addresData.subRegion,
                "wd:Submunicipality_Data": addresData.citySubdivision,
                "wd:Usage_Data" @( "wd:Public":"1"):  {
                  "wd:Type_Data" @("wd:Primary": addresData.primaryAddrFlag): {
                    "wd:Type_Reference": {
                      "wd:ID" @("wd:type":"Communication_Usage_Type_ID"): "BUSINESS"
                    }
                  },
                  ("wd:Use_For_Reference": {
                    "wd:ID" @("wd:type":"Communication_Usage_Behavior_ID"): "SHIPPING"
                  }) if (addresData.siteInActive == "N" and addresData.siteHoldAllPayFlag == "N"),
                    ("wd:Use_For_Reference": {
                    "wd:ID" @("wd:type":"Communication_Usage_Behavior_ID"): "BILLING"
                  }) if (addresData.siteInActive == "N" and addresData.siteHoldAllPayFlag == "N"),
                  ("wd:Use_For_Reference": {
                    "wd:ID" @("wd:type":"Communication_Usage_Behavior_ID"): "PROCUREMENT"
                  }) if (addresData.siteInActive == "N" and addresData.siteHoldAllPayFlag == "N"),
                  ("wd:Use_For_Reference": null) if (addresData.siteInActive != "N" or addresData.siteHoldAllPayFlag != "N")
                },
                ("wd:Address_Reference": {
                    "wd:ID" @("wd:type":"Address_ID"): addresData.addressId
                })if (addresData.siteInActive != "N" or addresData.siteHoldAllPayFlag != "N"),
                ("wd:Address_ID": addresData.addressId) if (addresData.siteInActive == "N" and addresData.siteHoldAllPayFlag == "N")
            }),
            "wd:Email_Address_Data" @("wd:Do_Not_Replace_All":"true"): flatten((vars.requestPayload.address.emails )) distinctBy ($) map (emaildata)  -> {
                "wd:Email_Address":  emaildata.emailAddress,
                "wd:Usage_Data" @("wd:Public":"1"): {
                  "wd:Type_Data" @("wd:Primary": emaildata.primaryEmailFlag): {
                    "wd:Type_Reference": {
                      "wd:ID" @("wd:type":"Communication_Usage_Type_ID"): "BUSINESS"
                    }
                  },
                  ("wd:Use_For_Reference": {
                    "wd:ID" @("wd:type":"Communication_Usage_Behavior_ID"): "SHIPPING"
                  }) if (emaildata.siteInActive == "N" and emaildata.siteHoldAllPayFlag == "N"),
                    ("wd:Use_For_Reference": {
                    "wd:ID" @("wd:type":"Communication_Usage_Behavior_ID"): "BILLING"
                  }) if (emaildata.siteInActive == "N" and emaildata.siteHoldAllPayFlag == "N"),
                  ("wd:Use_For_Reference": {
                    "wd:ID" @("wd:type":"Communication_Usage_Behavior_ID"): "PROCUREMENT"
                  })},

                ("wd:Email_Reference":{
                    "wd:ID" @("wd:type":"Email_ID"): emaildata.emailIdRef}) if (emaildata.siteInActive != "N" or emaildata.siteHoldAllPayFlag != "N"),
                ("wd:ID": emaildata.emailIdRef) if (emaildata.siteInActive == "N" and emaildata.siteHoldAllPayFlag == "N")
              
            }
        }
      }
    }
  }
}
}
}