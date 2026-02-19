%dw 2.0
/*
 * INT327b - mapping file
 * 20240813 Aurelia - Created mapping
 */
import first from dw::core::Strings
fun supplierGroupId(value) = vars.globalconfigvariable.Travel.int327.supplierGroupId[value]
output application/java
---
{
    SPM_Supplier_Email__c: payload.supplier.address.allEmailAddressesGroup[0].emailAddress,
    SPM_Inactive__c: if(upper(payload.supplier.businessEntityStatusValueId) == "ACTIVE") false else true,
    SPM_BizEntity_StatusVal_ID__c: payload.supplier.businessEntityStatusValueId,
    SPM_Supplier_Name__c: if (payload.supplier.supplierCategoryId == "Individuals") ((payload.worker.int327.lastName[0] default "") ++ " " ++ (payload.worker.int327.firstName[0] default "") ++ " " ++ (payload.worker.int327.middleName[0] default "")) else payload.supplier.supplierName,
    SPM_Supplier_ID__c: payload.supplier.supplierId,
    SPM_Accepted_Payment_Type_ID__c:  (payload.paymentTypes.paymentTypesAccepted.paymentTypeId[0])[8 to 10] default "",
    SPM_Supplier_Group_ID__c: supplierGroupId(payload.supplier.supplierGroupId) default "",
    SPM_WorkdayID__c: payload.supplier.wid,
    SPM_Supplier_Category_ID__c: if (payload.supplier.supplierCategoryId == "Individuals") ((Mule::p(("Travel.int327.org1." ++ payload.worker.int327.majorOffice[0])) default "WHO") ++ "ST") 
                      else ((Mule::p(("Travel.int327.org1." ++ payload.worker.int327.majorOffice[0])) default "WHO") ++ "EX"),
    SPM_ExternalID__c: payload.supplier.supplierId,
    SPM_IntegrationStatus__c: "Successful",
    Name: (if (payload.supplier.supplierCategoryId == "Individuals") ((payload.worker.int327.lastName[0] default "") ++ " " ++ (payload.worker.int327.firstName[0] default "") ++ " " ++ (payload.worker.int327.middleName[0] default "")) else payload.supplier.supplierName) first 80
}