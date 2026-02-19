%dw 2.0
/*
 * 20250806 - satyam pisal -  initial mapping
 * 20250910 - satyam pisal - updated mapping for companyId field
 */
output application/json
---
{
    "systemId": "GSM",
    "postingConfirmations": [
        {
            "docId": vars.financials.id,
            "overallPostingStatusCode": "success",
            "postingDocs": [
                {
                    "companyId": "WHO",
                    "documentNumber": vars.financials.document.cashAdvanceData.cashAdvanceId,
                    "fiscalYear": vars.originalRecord.paymentYear,
                    "paymentRelevantLineItems": [],
                    "postingDate": vars.originalRecord.paymentDate as Date as String {format: "yyyy-MM-dd"}
                }
            ],
            "systemMessages": []
        }
    ]
}