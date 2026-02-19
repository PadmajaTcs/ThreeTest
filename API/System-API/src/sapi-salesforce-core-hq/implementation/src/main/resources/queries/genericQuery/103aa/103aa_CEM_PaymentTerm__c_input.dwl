/*
 * 20250610 - ramya shenoy - initial file drafted for 103aa
 * 20250910 - ramya shenoy - field name update
 * 20250911 - ramya shenoy - query update requested by CEM for email fields
 */
"SELECT
Id,
Name,
LastModifiedDate,
LastModifiedBy.FederationIdentifier,
CreatedDate,
CreatedBy.FederationIdentifier,
CEM_Description__c,
CEM_ExpectedDate__c,
External_ID__c,
CEM_Amount__c,
CurrencyIsoCode,
CEM_PaymentRelease__c,
CEM_PaymentRequested__c,
CEM_OtherPaymentRelease__c
FROM CEM_PaymentTerm__c
WHERE CEM_Payment_Term__c = :id"