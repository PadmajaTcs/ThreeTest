%dw 2.0
output application/json
/*
 * 20250613 - purbayan saha - initial file drafted for 327baa
 */
---
(vars.azureResponse map ((item, index) -> {
        "id": item.id,
        "errorReason": vars.spmUpsertResponse.items[index].payload.errors.message joinBy  " || "
    })) filter ((item, index) -> vars.spmUpsertResponse.items[index].successful == false)