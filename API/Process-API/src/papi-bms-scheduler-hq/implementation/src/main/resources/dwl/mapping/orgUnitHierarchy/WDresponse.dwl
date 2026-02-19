%dw 2.0
output application/json 

---
(payload.data map{
    "orgName": $.orgName,
    "shortCode": $.shortCode,
    "budgetCenterFlag": $.budgetCenterFlag,
    "organizationId": $.organizationId,
    "region": $.region,
    "isActive": $.isActive,
    "supOrgId": $.OrgIdParent,
    "defaultOrgAssignment": $.defaultCostCenter
})filter(value)-> value.shortCode != null