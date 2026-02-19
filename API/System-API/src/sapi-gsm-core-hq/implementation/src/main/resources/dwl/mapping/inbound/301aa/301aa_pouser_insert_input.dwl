%dw 2.0
/*
 * 20250630 - Thanees Ahmed -  PEXV2 PO Creation Process input params for bulk insert table - Users
 */
output application/json
---
payload map {
  "batch_id": $.travelRequestId,
  "payment_currency_eft1": $.paymentCurrencyEft1,
  "payment_currency_eft2": $.paymentCurrencyEft2,
  "traveller_id": $.travellerId,
  "supervisor_vendor_id": $.supervisorId,
  "created_on": $.createdOn
}