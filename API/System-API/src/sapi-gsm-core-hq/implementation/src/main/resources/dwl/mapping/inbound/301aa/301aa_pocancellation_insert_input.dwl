%dw 2.0
/*
 * 20250630 - Thanees Ahmed -  PEXV2 PO Cancellation Process input params for bulk insert
 */
output application/json
---
payload map {
  "batch_id": $.travelRequestId,
  "created_on": $.createdOn
}