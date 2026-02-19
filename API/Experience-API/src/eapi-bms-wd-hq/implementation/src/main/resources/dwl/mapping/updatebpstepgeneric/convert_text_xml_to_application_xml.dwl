%dw 2.0
/*
 * 20240708 - abhishek sonavane - original version - convert text/xml to application/xml
 */
output application/xml
---
read(payload.^raw , 'application/xml')