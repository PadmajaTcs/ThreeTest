%dw 2.0
/*
 * 20250707 - Jagath Vasarla -  initial file drafted for INT-1086
 * 20250730 - Jagath Vasarla -  Added as Number for shelfLife INT-1086
 * 20250923 - Shubham Singh - Mapping changes
 */
output application/json
---
flatten(vars.fileContent.Report_Data.*Report_Entry map ((item) -> {
  "creationDate": (now() >> "CST") as String {format:"dd-MM-YYYY HH:mm:ss"},
  "purchasingCategory": item.Spend_Category_Reference,
  "lastUpdateDate": (now() >> "CST") as String {format:"dd-MM-YYYY HH:mm:ss"},
  "transactionType": item.Transaction_Type,
  "shelfLifeCode": item.Is_Expiry_Controlled as Number,
  "primaryUnitOfMeasure": item.Base_Unit,
  "itemDescription": item.Description,
  "itemName": item.Item_Name,
  "purchasingItemFlag": "Y",
  "inventoryItemFlag": "Y",
  "inventoryAssetFlag": "Y",
  "purchasingEnabledFlag": "Y",
  "mtlTransactionsEnabledFlag": "Y",
  "stockEnabledFlag": "Y",
  "criticalComponentFlag": 2,
  "lotDivisibleFlag": "Y",
  "longDescription": item.Description,
  "statusFlag": "N",
  "batchId": vars.batchId,
  "runDate":(now() >> "CST") as String {format:"dd-MM-YYYY HH:mm:ss"}
  }
))