%dw 2.0
/*
 * 20250112 - sai vanukuru - original version - payload for workday sapi call
 */
output application/xml
---
read(payload.^raw , 'application/xml')