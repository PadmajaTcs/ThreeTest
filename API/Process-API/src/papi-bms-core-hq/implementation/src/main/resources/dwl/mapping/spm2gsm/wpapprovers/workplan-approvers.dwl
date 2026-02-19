%dw 2.0
output application/json
---
{
  projectNumber:    payload."workPlanSpmExtId"               as String default null,
  projectRoleType:  "Project Approver " ++ payload."approvalRoleLevel" default null,
  employeeNumber:   payload."contactSpmExtId"                as String default null,
  projectPartyId:   payload."spmExtId"                       as Number default null,
  startDate:        payload."startDate"                        as Date default null,
  endDate:          payload."endDate"                          as Date default null
}