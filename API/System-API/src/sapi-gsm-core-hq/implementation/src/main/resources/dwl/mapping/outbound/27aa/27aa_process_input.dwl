%dw 2.0
 /*
* INT 27 - Mapping file Sync expenditure encumbrances
* 20250616 - Marius Paraschiv + Mapping the payload to json output
*/
output application/java
---
{
	"P_BATCH_ID": vars.batchId,
	"P_LAST_RUN_DATE": vars.lastRunDate
}