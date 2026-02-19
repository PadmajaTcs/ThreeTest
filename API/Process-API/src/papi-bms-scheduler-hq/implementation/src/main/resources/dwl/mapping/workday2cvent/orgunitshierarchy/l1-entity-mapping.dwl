%dw 2.0
output application/json
---
{
  "id": vars.entityId,
  "category": "Contact",
  "name": "Entity",
  "code": "Entity",
  "required": true,
  "type": "Choice - Single Answer",
  "details": {
    "displayType": "Dropdown",
    "choices": [
      {
        "text": p("workday.orgUnitsHierarchyCvent.entity.icc")
      },
      {
        "text": p("workday.orgUnitsHierarchyCvent.entity.who")
      },
      {
        "text": p("workday.orgUnitsHierarchyCvent.entity.unaids")
      },
      {
        "text": p("workday.orgUnitsHierarchyCvent.entity.unitaid")
      }
    ]
  }
}