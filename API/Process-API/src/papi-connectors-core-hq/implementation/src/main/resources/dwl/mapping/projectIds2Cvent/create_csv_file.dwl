%dw 2.0
/*
 * 20240623 - satyam pisal - original version - payload in csv format
 */
output application/csv quoteValues=true,escape="",header=true,separator=","
---
payload.projectId map {
	"ProjectCode": $
}
