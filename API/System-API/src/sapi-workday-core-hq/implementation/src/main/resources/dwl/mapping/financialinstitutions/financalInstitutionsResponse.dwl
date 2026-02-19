%dw 2.0
output application/json
var pay = payload.Envelope.Body.Get_Financial_Institutions_Response.Response_Data
/*
* Transform the XML file to JSON Output
* 2024-03-19 + Srinu Kayakokula + Mapping the payload to JSON Output
*/
---
pay.*Financial_Institution default [] map (item,index) -> {
    financialInstitutionReference: item.Financial_Institution_Reference.*ID  filter ($.@'type' == "WID") joinBy  "",
    financialInstitutionID: item.Financial_Institution_Data.Financial_Institution_ID,
    financialInstitutionReferenceID: item.Financial_Institution_Data.Financial_Institution_Reference_ID,
    financialInstitutionName: item.Financial_Institution_Data.Business_Entity_Data.Business_Entity_Name,
    createFinancialInstitutionfromCustomerReference: item.Financial_Institution_Data.Create_Financial_Institution_from_Customer_Reference,
    createFinancialInstitutionfromTaxAuthorityReference: item.Financial_Institution_Data.Create_Financial_Institution_from_Tax_Authority_Reference,
    createFinancialInstitutionfromSupplierReference: item.Financial_Institution_Data.Create_Financial_Institution_from_Supplier_Reference,
    createFinancialInstitutionfromInvestorReference: item.Financial_Institution_Data.Create_Financial_Institution_from_Investor_Reference,
    bankIdentifierCode: item.Financial_Institution_Data.Bank_Identifier_Code,
    bankCode: item.Financial_Institution_Data.Bank_Code

}