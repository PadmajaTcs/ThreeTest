%dw 2.0
output application/json
/*
 * 20250717 - soumallya dutta - email conversion for 1042
 */
---
{
  batchId: vars.batchId,
  intId: p('integrationId.suppliers.1042'),
  transactionName: (
    if (vars.fileName contains "Partner") "partner"
    else if (vars.fileName contains "Vendor") "vendor"
    else if (vars.fileName contains "Organization") "organization"
    else if (vars.fileName contains "PartnerSite") "partnerSite" 
	else null )
}