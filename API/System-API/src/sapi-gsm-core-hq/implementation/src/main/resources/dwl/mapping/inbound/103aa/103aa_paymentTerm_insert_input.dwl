%dw 2.0
output application/java
/*
 * 20250618 - ramya shenoy - initial file drafted for 103 AA+
 * 20250911 - ramya shenoy - mapping update as requested by CEM
 * 20251113 - Paraschiv Marius - update the format data type for creation and update date
 */
---
payload map ((item,index)->
  {
		"CEM_INTERFACE_ID": vars.batchId,
		"NAME": item.name,
		"DESCRIPTION": item.cemDescriptionC,
		"DUE_DATE": item.cemExpecteddateC as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"}  default  null,
		"RELATIVE_AMOUNT": item.cemAmountC,
		"LAST_UPDATE_DATE": ((item.lastmodifieddate as DateTime {format: "yyyy-MM-dd'T'HH:mm:ss.SSSX"} >> 'CET') as String {format: "dd-MMM-yyyy HH:mm:ss"}),
		"LAST_UPDATED_BY_EMAIL": item.lastmodifiedby.FederationIdentifier,
		"CREATION_DATE": ((item.createddate as DateTime {format: "yyyy-MM-dd'T'HH:mm:ss.SSSX"} >> 'CET') as String {format: "dd-MMM-yyyy HH:mm:ss"}),
		"CREATED_BY_EMAIL": item.createdby.FederationIdentifier
})