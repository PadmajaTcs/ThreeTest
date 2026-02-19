%dw 2.0
/*
 * 20250609 - abhishek sonavane - original version - appends failed record due to non existing user to gsm status update array 
 * 20250813 - abhishek sonavane - added transaction type field 
 */
output application/json
---
vars.gsmStatusUpdate +{
"status": "F",
"uniqueId": vars.vendorId,
"reason": "User doesn't exist in concur corresponding to vendor id "++ vars.vendorId,
"transactionType": "Identity Users API Call"
}