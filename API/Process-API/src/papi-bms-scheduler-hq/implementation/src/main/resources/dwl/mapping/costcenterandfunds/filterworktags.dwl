%dw 2.0
output application/json
---
vars.related_worktags filter(item)-> item.Organization_Reference_ID == payload.task[0].Reference_ID