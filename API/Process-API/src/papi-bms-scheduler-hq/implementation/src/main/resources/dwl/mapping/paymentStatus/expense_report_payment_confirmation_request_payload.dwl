%dw 2.0
/*
 * 20250806 - satyam pisal -  initial mapping
 */
output application/json
---
{
    "systemId": "GSM",
    "processingConfirmation": [
        {
            "docId": vars.financials.id,
            "processingStatusCode": "CP",
            "clearingDetails": [
                {
                    "clearingDate": vars.originalRecord.paymentDate as Date as String {format: "yyyy-MM-dd"},
                    "clearingAmount": vars.originalRecord.paymentAmount,
                    "clearingCurrency": vars.originalRecord.paymentCurrency,
                    "receiver": {
                        "receiverId": vars.originalRecord.vendorId,
                        "receiverName": vars.originalRecord.payeeName,
                        "receiverType": vars.originalRecord.supplierClassification
                    },
                    "clearingReference": {
                        "companyCode": "WHO",
                        "financialDocumentId": vars.financials.document.report.reportNumber,
                        "fiscalYear": vars.originalRecord.paymentYear,
                        "paymentRef": vars.originalRecord.invoicePaymentId,
                        "paymentMethod": "E"
                    }
                }
            ]
        }
    ]
}