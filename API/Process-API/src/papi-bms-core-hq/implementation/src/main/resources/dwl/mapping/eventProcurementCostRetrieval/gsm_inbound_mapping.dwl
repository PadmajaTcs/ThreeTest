%dw 2.0
/*
20250714- abhishek sonavane - Initial draft of gsm inbound mapping
20250717- abhishek sonavane - fixed mapping as per azure db output
20250717- abhishek sonavane - fixed dwl mapping by adding comma
20250724- abhishek sonavane - Added SkipNullOn
20251013- sai vanukuru - added inviteeId and contactId mapping
20251028- sai vanukuru - lower camelized inviteeId and contactId fields
*/
output application/json skipNullOn="everywhere"
---
payload map (item) -> {
  eventId: item.eventid  default null,
  status: item.status  default null,
  eventStatus: item.eventstatus default null,
  eventLastUpdDate: item.eventlastmodifieddatecet as DateTime as String {format: "dd-MMM-YYYY HH:MM:ss"}  default null,
  itemId: item.budgetitemid default null,
  itemLastUpdDate: item.budgetitemlastmodifieddatecet as DateTime as String {format: "dd-MMM-YYYY HH:MM:ss"} default null,
  requisitionNumber: item.requisitionnumber default null,
  requisitionLineNum: item.requisitionlinenumber default null,
  trNumber: item.travelrequestnumber default null,
  costType: item.costtype default null,
  itemName: item.budgetitemname default null,
  categoryId: item.categoryid default null,
  subCategoryId: item.subcategoryid default null,
  itemDate: item.date.timestamp as DateTime as String {format: "dd-MMM-YYYY HH:MM:ss"} default null,
  currencyCode: item.currency default null,
  deletedFlag: item.deleted default null,
  budgetedCost: item.cost default null,
  createdOn: vars.currentDateTime as DateTime as String {format: "dd-MMM-YYYY HH:mm:ss"},
  inviteeId: item.inviteeid default null,
  contactId: item.contactid default null,
  batchId: vars.batchId
}