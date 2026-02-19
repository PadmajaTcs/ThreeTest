%dw 2.0
output application/json
---
(vars.hierarchy..WID) map{
	"sourceId": $,
	"typeObject": p('dangerpayareas.typeObject')
}