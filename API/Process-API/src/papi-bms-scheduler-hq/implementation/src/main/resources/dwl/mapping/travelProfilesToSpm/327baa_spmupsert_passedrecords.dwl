%dw 2.0
output application/json
/*
 * 20250613 - purbayan saha - initial file drafted for 327baa
 */
---
(vars.azureResponse filter ((item, index) -> vars.spmUpsertResponse.items[index].successful == true)).id