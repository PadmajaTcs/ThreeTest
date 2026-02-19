%dw 2.0
/*
 * 20250707 - Jagath Vasarla - inital file drafted for INT-1086
 * 20250730 - Jagath Vasarla - Updated lastUpdateDate mapping
 */
output application/json
---
payload map ((item, index) -> 
{
  "creationDate": item.creationDate,
  "purchasingCategory": item.purchasingCategory,
  "lastUpdateDate": item.lastUpdateDate,
  "transactionType": item.transactionType,
  "shelfLifeCode": item.shelfLifeCode,
  "primaryUnitOfMeasure": item.primaryUnitOfMeasure,
  "itemDescription": item.itemDescription,
  "itemName": item.itemName,
  "purchasingItemFlag": item.purchasingItemFlag,
  "inventoryItemFlag": item.inventoryItemFlag,
  "inventoryAssetFlag": item.inventoryAssetFlag,
  "purchasingEnabledFlag": item.purchasingEnabledFlag,
  "mtlTransactionsEnabledFlag": item.mtlTransactionsEnabledFlag,
  "stockEnabledFlag": item.stockEnabledFlag,
  "criticalComponentFlag": item.criticalComponentFlag,
  "lotDivisibleFlag": item.lotDivisibleFlag,
  "longDescription": item.longDescription,
  "statusFlag": item.statusFlag,
  "batchId": item.batchId,
  "runDate":item.runDate
})