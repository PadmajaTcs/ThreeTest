%dw 2.0
/*
 * 20240620 - abhishek sonavane - original version - appends successful records to gsm status update array 
 */
output application/json
---
vars.gsmStatusUpdate +{
"status": "P",
"uniqueId": vars.vendorId
}