%dw 2.0
/*
 * 20250728 - sai vanukuru - initial draft
 * 20250730 - sai vanukuru - created on set to CET timezone
 * 20250806 - sai vanukuru - updated the date format for travel start date and end date
 */
output application/json
var payment = upper(vars.financials.content.document.report.reportCustom11Code[0])
---
[{
  "batchId": vars.financials.content.document.report.reportId[0],
  "travelClaimNumber": vars.financials.content.document.report.reportNumber[0],
  "concurTrId": vars.financials.content.document.report.requestId[0][0],
  "travelType": vars.financials.content.document.report.reportCustom8Code[0],
  "paymentType": if(payment == 'EFT 1ST' or payment == 'EFT 2ND') payment else vars.financials.content.document.report.reportCustom11Value[0],
  "paymentCurrencyEft1": vars.financials.content.document.employee.employeeCustom6Code[0],
  "paymentCurrencyEft2": vars.financials.content.document.employee.employeeCustom7Code[0],
  "travelStartDate": ((vars.financials.content.document.report.reportCustom14Code[0]) as Date { format : 'yyyy-MM-dd'}) as Date { format : 'dd-MMM-yyyy'},
  "travelEndDate": ((vars.financials.content.document.report.reportCustom18Code[0]) as Date { format : 'yyyy-MM-dd'}) as Date { format : 'dd-MMM-yyyy'},
  "lumpsumTravel": "N",
  "capacity": vars.financials.content.document.report.reportCustom16Code[0],
  "remarks": vars.financials.content.document.report.reportName[0],
  "travellerId": vars.financials.content.document.employee.employeeId[0],
  "supervisorVendorId": vars.approver,
  "showIndicator": vars.financials.content.document.report.reportCustom20Code[0],
  "createdOn": (now() >> "CET") as Date { format : 'dd-MMM-yyyy'}
}]