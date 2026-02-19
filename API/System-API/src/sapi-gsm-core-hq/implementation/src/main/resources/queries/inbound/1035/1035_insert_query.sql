INSERT INTO XXWHO_PO_RECEIPT_INBOUND_STG
  (PO_TYPE,PO_NUMBER,RECEIPT_DATE,RECEIPT_NOTES,CREATED_BY,RECEIPT_NUMBER,ITEM_CODE,
   TEMPORARY_LOCATION,PO_LINE_REF_ID,RECEIPT_QTY,RECEIPT_UOM,PAYMENT_AMOUNT,
   RECEIPT_COMMENTS,UNIT_PRICE,STATUS_FLAG,SOURCE,BATCH_ID,RUN_DATE)
VALUES 
  (:poType,:poNumber,TO_DATE(:receiptDate,'DD-MM-YYYY'),:receiptNotes,:createdBy,:receiptNumber,:itemCode,
   :temporaryLocation,:poLineRefId,:receiptQty,:receiptUom,:paymentAmount,
   :receiptComments,:unitPrice,:statusFlag,:source,:batchId,TO_DATE(:runDate,'DD-MM-YYYY HH24:MI:SS'))