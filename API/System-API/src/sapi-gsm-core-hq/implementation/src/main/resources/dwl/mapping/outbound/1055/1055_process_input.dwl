%dw 2.0
/*
 * 20250630 - sai vanukuru - initial draft added for INT-1055
 */
import * from dw::core::URL
output application/json
var decode = read(decodeURI(vars.propertyValue), "application/json")
---
{
	IP_MEETING_REQUEST_ID: decode.meetingId,
	IP_PROJECT1_NUMBER: decode.project1,
	IP_PROJECT1_COST: decode.project1_cost,
	IP_PROJECT2_NUMBER: decode.project2,
	IP_PROJECT2_COST: decode.project2_cost,
	IP_PROJECT3_NUMBER: decode.project3,
	IP_PROJECT3_COST: decode.project2_cost
}