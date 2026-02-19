%dw 2.0
output application/json
/*
 * 20250710 - abhishek sonavane - initial draft for EVENT COST DETAIL insert mapping
 * 20251013 - sai vanukuru - added mapping for inviteeId and contactId
 */
---
payload map {
  "batch_id": $.batchId,
  "event_id": $.eventId,
  "status": $.status,
  "event_status": $.eventStatus,
  "event_last_upd_date": $.eventLastUpdDate,
  "item_id": $.itemId,
  "item_last_upd_date": $.itemLastUpdDate,
  "requisition_number": $.requisitionNumber,
  "requisition_line_num": $.requisitionLineNum,
  "tr_number": $.trNumber,
  "cost_type": $.costType,
  "item_name": $.itemName,
  "category_id": $.categoryId,
  "sub_category_id": $.subCategoryId,
  "item_date": $.itemDate,
  "currency_code": $.currencyCode,
  "deleted_flag": $.deletedFlag,
  "budgeted_cost": $.budgetedCost,
  "interfaced_flag": $.interfacedFlag,
  "created_on": $.createdOn,
  "invitee_id": $.inviteeId,
  "contact_id": $.contactId
}
