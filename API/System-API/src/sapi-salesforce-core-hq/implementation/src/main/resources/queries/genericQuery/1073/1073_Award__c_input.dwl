"SELECT
id,
External_ID__c,
CEM_GSM_Award_Number__c,
CEM_ExchangeRateOverride__c,
CEM_Funds_Available_in_USD__c,
CEM_PscPercent__c
From Award__c
Where External_ID__c IN (:id)"