%dw 2.0
/*
 * 20251204 - Aurelia Cadar - 126tmp stored procedure input
 */
output application/json
---
{
	batchId: vars.batchId,
	spmAccountJSONArray: write(payload.spmAccounts, 'application/json'),
	spmRoleJSONArray: write(payload.spmRoles, 'application/json')
}