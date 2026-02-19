%dw 2.0
import * from dw::core::Strings
output application/java
---
{
	"objectName": "Award__c",
	"externalIdName": "External_ID__c",
	"data": payload map 
    {   
        "External_ID__c": if(!isBlank($.awardId)) $.awardId as String else $.awardId,
        "CEM_Funds_Available_in_USD__c": $.totalFundsavblAmtUsd/(1 + ($.cemPscpercentC default 0)),
        "CEM_ExchangeRateOverride__c":$.actualExchangeRate
    }
}