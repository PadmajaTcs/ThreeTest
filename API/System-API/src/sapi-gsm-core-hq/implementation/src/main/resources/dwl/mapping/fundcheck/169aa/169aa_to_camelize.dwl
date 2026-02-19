%dw 2.0
/*
 * 20250605 - abhishek sonavane - camelize stored procedure output
 */
import * from dw::core::Strings
output application/json
---
{
	"packetId": payload.P_PACKET_ID,
	"fundCheckStatus": payload.P_FUND_CHECK_STATUS,
	"encumbranceStatus": payload.P_ENCUMBRANCE_STATUS,
	"status": payload.P_STATUS,
}