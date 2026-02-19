%dw 2.0
/* 
  20250714- abhishek sonavane - lastrundate parameter for azure select query
*/
output application/json
---
{
  (vars.propertyName) : vars.propertyValue as DateTime as String {format: "yyyy-MM-dd'T'HH:mm:ss"} default null
}