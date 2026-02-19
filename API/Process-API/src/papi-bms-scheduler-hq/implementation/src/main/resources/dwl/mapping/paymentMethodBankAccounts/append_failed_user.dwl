%dw 2.0
/*
 * 20250609 - abhishek sonavane - original version - appends failed records to gsm status update array
 * 20250813 - abhishek sonavane - added transaction type field  
 */
output application/json
---
vars.gsmStatusUpdate +{
"status": "F",
"uniqueId": vars.vendorId,
"reason": (error.description default ""),
"transactionType": "PATCH Users API Call"
}