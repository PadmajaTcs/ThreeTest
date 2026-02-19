%dw 2.0
/*
 * 20250707 -snehith pabba-  initial draft for INT-1088
 * 20250716 -snehith pabba-  Added date time format 
 */
output application/json 
---
{
	"lastRunDate": vars.propertyValue as DateTime as String {format: "yyyy-MM-dd'T'HH:mm:ss"} default null,
}