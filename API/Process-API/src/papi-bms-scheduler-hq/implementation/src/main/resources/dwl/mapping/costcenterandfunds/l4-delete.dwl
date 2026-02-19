%dw 2.0
output application/json
---
vars.inactive_grants map{
	"sourceId": $.WDID4,
	"typeObject": p('costcenterandfunds.typeObject')
}