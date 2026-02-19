%dw 2.0
output application/json
/*
* Transform the SAP Concur JSON Output
* 2024-05-06 + Srinu Kayakokula + Mapping the SAP Concur JSON Output
* 20240813 - Marius Paraschiv + Update mapping in conformity with requirement
*/
fun orgUnit2(value) = vars.globalconfigvariable.Travel.int327.org2[value]
fun supplierGroupId(value) = vars.globalconfigvariable.Travel.int327.supplierGroupId[value]
var emailAddress = vars.supplierData.address.allEmailAddressesGroup[0].emailAddress
---
{
   schemas:  ["urn:ietf:params:scim:schemas:core:2.0:User"] ,
   userName: emailAddress,
   active: upper(vars.supplierData.supplier.businessEntityStatusValueId) == "ACTIVE",
   name: {
       familyName: if (vars.supplierData.supplier.supplierCategoryId == "Individuals") vars.workerData.data.worker.lastName[0] else vars.supplierData.supplier.supplierName,
       givenName: if (vars.supplierData.supplier.supplierCategoryId == "Individuals") vars.workerData.data.worker.firstName[0] else vars.supplierData.supplier.supplierName,
       middleName: if (vars.supplierData.supplier.supplierCategoryId == "Individuals") vars.workerData.data.worker.middleName[0] else vars.supplierData.supplier.supplierName
   },
   emails: [{ 
       value: emailAddress,
       "type": Mule::p('Travel.int327.emailType')
   }],
   entitlements: ["Expense","Request","Travel"],
   "urn:ietf:params:scim:schemas:extension:enterprise:2.0:User":{
       employeeNumber: vars.supplierData.supplier.supplierId,
       companyId: Mule::p('Travel.int327.testEnv')
   },
   "urn:ietf:params:scim:schemas:extension:spend:2.0:User": {
       locale: Mule::p('Travel.int327.locale'),
       country: vars.supplierData.address.allAddressesGroup.countryAlpha2Code[0],
       ledgerCode: Mule::p('Travel.int327.ledgerCode'),
       reimbursementCurrency: vars.supplierData.defaultCurrencyId,
       cashAdvanceAccountCode: "456",
       customData: [
           {
               id: "custom1",
               value: vars.workerData.data.worker.costCenterCode[0]
           },
           {
               id: "custom5",
               value: supplierGroupId(vars.supplierData.supplier.supplierGroupId) default ""
           },
           {
               id: "custom6",
               value: (vars.supplierData.paymentTypes.paymentTypesAccepted.paymentTypeId[0])[8 to 10] default ""
           },
           {
               id: "custom7",
               value: (vars.supplierData.paymentTypes.paymentTypesAccepted.paymentTypeId[1])[8 to 10] default ""
           },
           {
               id: "custom12",
               value: vars.workerData.data.worker.primaryDutyStationCountryCode[0]
           },
           {
               id: "custom13",
               value: supplierGroupId(vars.supplierData.supplier.supplierGroupId) default ""
           },
           {
               id: "custom14",
               value: supplierGroupId(vars.supplierData.supplier.supplierGroupId) default "" ++ " " ++ (orgUnit2(vars.workerData.data.worker.majorOffice[0]) default "Expense Only")
           },
           {
               id: "custom17",
               value: vars.supplierData.supplier.wid
           },
           {
               id: "custom21",
               value: if (vars.supplierData.supplier.supplierCategoryId == "Individuals") ((Mule::p(("Travel.int327.org1." ++ vars.workerData.data.worker.majorOffice[0])) default "WHO") ++ "ST") 
                      else ((Mule::p(("Travel.int327.org1." ++ vars.workerData.data.worker.majorOffice[0])) default "WHO") ++ "EX")
           },
           {
               id: "orgUnit1",
               value: (Mule::p(("Travel.int327.org1." ++ vars.workerData.data.worker.majorOffice[0])) default "WHO")
           },
           {
               id: "orgUnit2",
               value: vars.workerData.data.worker.majorOffice[0]
           },
           {
               id: "orgUnit3",
               value: vars.workerData.data.worker.costCenterCode[0]
           },
           {
               id: "orgUnit4",
               value: vars.workerData.data.worker.departmentCode[0]
           }      
       ]
   },
   ("urn:ietf:params:scim:schemas:extension:spend:2.0:Role": {
       "roles": [
            {
                "roleName": "EXP_APPROVER",
                "roleGroups": []
            },
            {
                roleName: "REQ_APPROVER",
                roleGroups: []
            }
        ]
   }) if vars.supplierData.supplier.supplierGroupId == "Individuals",
   ("urn:ietf:params:scim:schemas:extension:spend:2.0:Approver": {
        "report": [
            {
                approver: {
                    value: vars.managerData.Resources[0].id,
                    displayName: vars.managerData.Resources[0].displayName,
                    employeeNumber: vars.managerData."urn:ietf:params:scim:schemas:extension:enterprise:2.0:User".employeeNumber
                },
                primary: true
            }
        ]
    }) if vars.supplierData.supplier.supplierGroupId == "Individuals",
    "urn:ietf:params:scim:schemas:extension:travel:2.0:User": {
        "ruleClass": {
            id: supplierGroupId(vars.supplierData.supplier.supplierGroupId) default "" ++ " " ++ (orgUnit2(vars.workerData.data.worker.majorOffice[0]) default "Expense Only")
        },
            groups: [],
            customFields: [{
                name: "Travel Custom Field 1",
                value: vars.workerData.data.worker.costCenterCode[0]
            },{
                name: "Travel Custom Field 2",
                value: vars.workerData.data.worker.primaryDutyStationCountryCode[0]
            },
            {
                name: "Travel Custom Field 3",
                value: vars.workerData.data.worker.majorOffice[0]
            }]
    }
}