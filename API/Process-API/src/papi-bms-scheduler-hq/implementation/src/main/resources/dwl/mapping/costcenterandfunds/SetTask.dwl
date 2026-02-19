%dw 2.0
output application/json
/*
* 20240612 - Abhilash - bug 95063 - the mapping changed in setting the task
*/
---
payload map{
	"WDID": $.data.WID3 joinBy "",
    "parentCode": $.taskParent,
    "shortCode": $.data.taskCode joinBy "",
    "value": $.data.taskName joinBy ""
    
}
