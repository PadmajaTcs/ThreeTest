%dw 2.0
/*
 * 20250630 - Thanees Ahmed -  PEXV2 PO Creation Process input params for bulk insert table - travel requests
 * 20250721 - Thanees Ahmed -  Added cash advance id attribute
 */
output application/json
---
payload map {
  "batch_id": $.travelRequestId,
  "emergency_travel": $.emergencyTravel,
  "travel_request_number": $.travelRequestNumber,
  "travel_type": $.travelType,
  "payment_method": $.paymentMethod,
  "travel_start_date": $.travelStartDate,
  "travel_end_date": $.travelEndDate,
  "lump_sum_option": $.lumpSumOption,
  "travel_agent_vendor": $.travelAgentVendor,
  "capacity": $.capacity,
  "travel_purpose": $.travelPurpose,
  "remarks": $.remarks,
  "exp_type": $.expenseType,
  "cash_advance": $.cashAdvance,
  "cash_advance_currency": $.cashAdvanceCurrency,
  "cash_advance_id": $.cashAdvanceId,
  "created_on": $.createdOn
}