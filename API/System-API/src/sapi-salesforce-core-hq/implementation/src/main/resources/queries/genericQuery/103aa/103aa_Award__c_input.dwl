/*
 * 20250610 - ramya shenoy - initial file drafted for 103aa
 * 20250908 - ramya shenoy - updated query to retrieve pooled award Id for CR#4003 and updated field names
 * 20250911 - ramya shenoy - query update requested by CEM for email fields
 * 20250917 - ramya shenoy - Query update requested by CEM for record type
 * 20251103 - Paraschiv Marius - update the query request with levy fields
 * 20251103 - Paraschiv Marius - add the who regional field inside of soql
 * 20251106 - Paraschiv Marius - update the soql request with last new points
 * 20260107 - Alex Stan - added new field to the query
 */
"SELECT
Id,
Name,
External_ID__c,
CEM_Record_Type_Name__c,
CEM_AwardNumber__c,
CEM_Award_SF_Number__c,
CEM_AwardLongTitle__c,
CEM_Description__c,
CEM_StartDate__c,
CEM_EndDate__c,
CEM_AwardClosedDate__c,
CEM_AwardPurpose__c,
CEM_AwardManager__r.FederationIdentifier,
CEM_AwardAdministrator__r.FederationIdentifier,
WHO_ResponsibleWHOOrganization__r.Name,
WHO_ResponsibleWHOOrganization__r.CEM_WhoRegionalOfficeExternalId__c,
CEM_Contributor__r.External_ID__c,
CEM_Contributor__r.Name,
CEM_PscPercent__c,
CEM_AwardForm__c,
CEM_FundingOpportunity__r.CurrencyIsoCode,
CEM_Amount__c,
CurrencyIsoCode,
CEM_ExchangeRateOverride__c,
CEM_UNExchangeRate__c,
CEM_FundingOpportunity__r.CEM_ResponsibleWHOOrganization__r.Name,
CEM_DonorReferenceNumber__c,
CEM_ProposalTrackingNumber__c,
CEM_FundingOpportunity__r.CEM_UmbrellaGrant__r.Name,
CEM_FundCategory__c,
CEM_AARGSCTeamMember__c,
CEM_AARGSCTeamMember__r.FederationIdentifier,
LastModifiedDate,
LastModifiedBy.Email,
CreatedBy.Email,
CreatedDate,
CEM_Fund__r.CEM_ShortGsmCode__c,
CEM_Fund__r.External_ID__c,
CEM_Envelope__r.CEM_External_ID__c,
CEM_Envelope__r.Name,
CEM_Envelope__r.CEM_Contribution_Amount__c,
CEM_Agreement__r.CEM_Amount__c,
CEM_Umbrella_Grant_Grouping__c,
CEM_GSMIntegrationStatus__c,
CEM_Pool__r.External_ID__C,
RecordType.Name,
LastModifiedBy.FederationIdentifier,
CreatedBy.FederationIdentifier,
CEM_FundingOpportunity__r.CEM_1UnLevy__c,
CEM_FundingOpportunity__r.CEM_1UnLevyAmount__c,
CEM_FundingOpportunity__r.CEM_UmbrellaGrant__r.Amount,
CEM_FundingOpportunity__r.Amount
FROM Award__c
WHERE Id = :id"