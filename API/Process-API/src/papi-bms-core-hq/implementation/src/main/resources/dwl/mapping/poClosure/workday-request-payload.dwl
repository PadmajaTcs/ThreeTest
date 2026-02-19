%dw 2.0
/*
* 20250708 - shubham singh - inital file drafted for INT-1038
*/
output application/json
---
payload map ((item, index) -> 
    {
        "companyReferenceId" : "CH_WHO_and_Hosted_Entities",
        "procurementDocumentTypeId" : "PROCUREMENT_DOCUMENT_TYPE-15-3",
        "procurementMassCloseRequestName" : "PO closure for Batch ID -" ++ item.batchId ++ item.poNumber,
        "memo" : item.poClosureRemarks,
        "documentNumber" : item.poNumber
    }
)