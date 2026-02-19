%dw 2.0
/*
 * 20250708 - purbayan saha - initial file drafted for int1033
 * 20250716 - purbayan saha - updated null check condition
 * 20250722 - purbayan saha - updated address mapping logic
 */
output application/json
var header = vars.workdayPayload.Report_Data.Report_Entry
var consignee = vars.workdayPayload.Report_Data.Report_Entry.Consignee_Address
var shipping = vars.workdayPayload.Report_Data.Report_Entry.Ship_To_Address
---
[
    ({
        "STATE": consignee.Country_Region_Description,
        "CITY": if (header.Purchase_Order_Category == "GOODS") consignee.Municipality else null,
        "ADDRESS_TYPE": if (header.Purchase_Order_Category == "GOODS") "C" else null,
        "ADDRESS_NAME": if (header.Purchase_Order_Category == "GOODS") consignee.Location_Name else null,
        "ADDRESS_LINE1": if (header.Purchase_Order_Category == "GOODS") consignee.Address_Line_1 else null,
        "ADDRESS_LINE2": if (header.Purchase_Order_Category == "GOODS") consignee.Address_Line_2 else null,
        "ADDRESS_LINE3": if (header.Purchase_Order_Category == "GOODS") consignee.Address_Line_3 else null,
        "CREATED_BY": header.Created_By,
        "COUNTRY": consignee.Country_ISO_Code,
        "POSTAL_CODE": consignee.Postal_Code,
        "LAST_UPDATED_BY": if (header.Purchase_Order_Category == "GOODS") header.Buyer_ID else null,
        "CREATION_DATE": vars.creationDate,
        "BP_EVENT_ID": header.Event_WID,
        "PO_NUMBER": header.Document_Number,
        "BATCH_ID": vars.batchId
    }) if (!isEmpty(consignee)),
    ({
        "STATE": shipping.Country_Region_Description,
        "CITY": if (header.Purchase_Order_Category == "GOODS") shipping.Municipality else null,
        "ADDRESS_TYPE": if (header.Purchase_Order_Category == "GOODS") "S" else null,
        "ADDRESS_NAME": if (header.Purchase_Order_Category == "GOODS") shipping.Location_Name else null,
        "ADDRESS_LINE1": if (header.Purchase_Order_Category == "GOODS") shipping.Address_Line_1 else null,
        "ADDRESS_LINE2": if (header.Purchase_Order_Category == "GOODS") shipping.Address_Line_2 else null,
        "ADDRESS_LINE3": if (header.Purchase_Order_Category == "GOODS") shipping.Address_Line_3 else null,
        "CREATED_BY": header.Created_By,
        "COUNTRY": shipping.Country_ISO_Code,
        "POSTAL_CODE": shipping.Postal_Code,
        "LAST_UPDATED_BY": if (header.Purchase_Order_Category == "GOODS") header.Buyer_ID else null,
        "CREATION_DATE": vars.creationDate,
        "BP_EVENT_ID": header.Event_WID,
        "PO_NUMBER": header.Document_Number,
        "BATCH_ID": vars.batchId
    }) if (!isEmpty(shipping))
]