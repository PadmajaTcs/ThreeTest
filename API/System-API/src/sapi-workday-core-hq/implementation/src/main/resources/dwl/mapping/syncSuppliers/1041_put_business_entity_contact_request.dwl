%dw 2.0
/*
 * 20250716 - Jagath Vasarla - Initial draft for INT1041
 * 20250801 - Jagath Vasarla - Updated Business Entity Contact Data Mapping
 * 20250805 - Jagath Vasarla - Updated Business_Entity_Contact_Data logic
 * 20250806 - Jagath Vasarla - Updated Email ID Element Details
 * 20250813 - Jagath Vasarla - skip empty values to workday
 * 20250813 - Jagath Vasarla - Update Contact Data
 * 20250819 - Jagath Vasarla - Added Usage Type for contacts
 * 20250820 - Jagath Vasarla - Update Multiple email contacts
 * 20250903 - Snehith Pabba  - Added Do_Not_Replace_All for issue WHO-8243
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
      wd#"Put_Business_Entity_Contact_Request": {
        "wd:Business_Entity_Contact_Data": {
          "wd:Business_Entity_Contact_ID": payload.contactIdRef[0],
          "wd:Supplier_Reference": {
            "wd:ID" @("wd:type":"Supplier_ID"): vars.requestPayload.vendorNum
          },
          "wd:Business_Entity_Contact_Personal_Data":{
          "wd:Name_Data":  {
              "wd:Name_Detail_Data":{
            "wd:Country_Reference": {
              "wd:ID" @( "wd:type":"ISO_3166-1_Alpha-2_Code"): payload.countryCode[0]
            },
            "wd:First_Name": payload.firstName[0],
            "wd:Last_Name": payload.lastName[0]
          }
          },
          "wd:Contact_Data": {    	
           "wd:Email_Address_Data" @("wd:Do_Not_Replace_All":"true"):  
            payload map (contact,index) -> if(!isEmpty(contact.contactEmailId)) {
              "wd:Email_Address":  contact.contactEmailId,
              "wd:Usage_Data" @("wd:Public":"1"): {
                  "wd:Type_Data" @("wd:Primary": if(index == 0) "1" else "0"): {
                    "wd:Type_Reference": {
                      "wd:ID" @("wd:type":"Communication_Usage_Type_ID"): "WORK"
                    }
                  }
               },
              ("wd:Email_Reference":{
                    "wd:ID" @("wd:type":"Email_ID"): contact.contactEmailRef}) if (contact.siteInActive != "N" or contact.siteHoldAllPayFlag != "N"),
                ("wd:ID" : contact.contactEmailRef) if (contact.siteInActive == "N" and contact.siteHoldAllPayFlag == "N")  
            } else {}
          }
          }
        }
        }
      }
    }
  }