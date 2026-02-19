WITH
 LatestLocations AS (
						SELECT 
						 SourceFileName
						,effectiveDate
						,LocationName
						,PrimaryAddressIsShipping
						,PrimaryAddressIsBilling
						,addressLine1
						,addressLine2
						,addressLine3
						,PrimaryAddressCity
						,PrimaryAddressCountryISOCode
						,PrimaryAddressPostalCode
						,countryRegionName
						,InactiveEffectiveDate
						,PrimaryPhoneNumber
						,ConsigneeContactName
						,ConsigneeContactTitle
						,[location]
						,InternalLocation
						,CreatedMoment
						,rn = ROW_NUMBER() OVER (PARTITION BY [location] ORDER BY effectiveDate DESC)
						FROM int1088.MS_LocationDelta
						WHERE EffectiveDate > CONVERT(DATETIMEOFFSET(3), :lastRunDate) /* LastRunDateTime ISO8601 UTC time zone */
)
SELECT
 SourceFileName
,effectiveDate
,LocationName
,PrimaryAddressIsShipping
,PrimaryAddressIsBilling
,addressLine1
,addressLine2
,addressLine3
,PrimaryAddressCity
,PrimaryAddressCountryISOCode
,PrimaryAddressPostalCode
,countryRegionName
,InactiveEffectiveDate
,PrimaryPhoneNumber
,ConsigneeContactName
,ConsigneeContactTitle
,[location]
,InternalLocation
,CreatedMoment
FROM LatestLocations
WHERE rn = 1;