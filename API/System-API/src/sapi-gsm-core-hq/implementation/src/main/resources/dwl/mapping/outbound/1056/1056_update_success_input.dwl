/*
 * 20240624 - abhishek sonavane  - original version - prepares input payload for outbound status success records
 */
output application/json
---
[
	{
		batchId: vars.batchId
	}
]