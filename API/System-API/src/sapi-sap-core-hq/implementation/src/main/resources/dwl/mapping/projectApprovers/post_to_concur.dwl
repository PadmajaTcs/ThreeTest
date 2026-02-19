%dw 2.0
/*
 * 20250609 - satyam pisal - original version - payload in csv format
 * 20250711 - satyam pisal - updated payload structure
 */
output text/plain
var keys = ["100", "0", "SSO", "UPDATE", "EN", "N", "N", "", "", "", "", "", "", "", "", "", ""]
var headerLine = keys[0 to 6] reduce ((item, accumulator = {}) -> accumulator ++ {
    key: item
})
---
write(headerLine, "application/csv", {header: false})
++
write(payload map {
	(keys[0]): "710",
	(keys[1]): $.approvalType,
	(keys[2]): $.vendorId,
	(keys[3]): $.costCenter,
	(keys[4]): $.projectCode,
	(keys[5]): "",
	(keys[6]): "",
	(keys[7]): "",
	(keys[8]): "",
	(keys[9]): "",
	(keys[10]): "",
	(keys[11]): "",
	(keys[12]): "",
	(keys[13]): "",
	(keys[14]): $.approvalLimit,
	(keys[15]): "USD",
	(keys[16]): $.approvalLevel,
}, "application/csv", {header: false})