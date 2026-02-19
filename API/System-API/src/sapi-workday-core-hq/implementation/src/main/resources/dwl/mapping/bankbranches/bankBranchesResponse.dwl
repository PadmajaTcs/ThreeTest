%dw 2.0
output application/json
/*
* Transform the XML file to JSON Output
* 2024-01-26 + Srinu Kayakokula + Mapping the payload to JSON Output
* 2024-04-25 + Aurelia : updated mapping
*/
---
vars.result.Envelope.Body.Get_Bank_Institution_Record_Branches_Response.Response_Data.*Bank_Institution_Record_Branch map {
    wid: $.Bank_Institution_Record_Branch_Reference.*ID[?($.@"type" == "WID")][0],
    bankInstitutionRecordUniqueID: $.Bank_Institution_Record_Branch_Reference.*ID[?($.@"type" == "Bank_Institution_Record_Unique_ID")][0],
    "iso3166-1Alpha-3Code": $.Bank_Institution_Record_Branch_Data.Country_Reference.*ID[?($.@"type" == "ISO_3166-1_Alpha-3_Code")][0],
    uniqueID: $.Bank_Institution_Record_Branch_Data.Unique_ID,
    bankID: $.Bank_Institution_Record_Branch_Data.Bank_ID,
    bankName: $.Bank_Institution_Record_Branch_Data.Bank_Name,
    branchID: $.Bank_Institution_Record_Branch_Data.Branch_ID,
    branchName: $.Bank_Institution_Record_Branch_Data.Branch_Name,
    bankIdentificationCode: $.Bank_Institution_Record_Branch_Data.Bank_Identification_Code
}
