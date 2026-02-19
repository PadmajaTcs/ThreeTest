%dw 2.0
import firstWith from dw::core::Arrays

/**
 * Prepare values for lookups on Salesforce.
 */

fun createSpmLookupSearchValues(arrayWithValues,nameOfOriginalPayloadField, fieldPrefix = null)	= 
(
    (arrayWithValues[nameOfOriginalPayloadField] map (
        if(isEmpty(fieldPrefix))
            $
        else
            fieldPrefix ++ $ as String
        ) default null) distinctBy $
) joinBy  "','"

fun createSpmLookupSearchMultipleValues(arrayWithValues,namesOfOriginalPayloadFields)	= 
	distinctBy(
		arrayWithValues[(namesOfOriginalPayloadFields splitBy("."))[0]] default [] ++ 
		arrayWithValues[(namesOfOriginalPayloadFields splitBy("."))[1]] default [], (
			(entry, index) -> entry
		)
	)  joinBy  "','"


/**
 * Functions to translate lookups from Salesforce.
 */

// NOTE: 
//  If translation/lookup us by External Id don't mention it in the name, 
//  as that is the rule. Only mention if otherwise. 
//  This way it's easier to read (it's only more verbose IF necessary)

fun translateAccount(externalId, aggregator)			= (aggregator	firstWith ((entry, index)	-> entry."External_ID__c"		    == externalId)).Id
fun translateAccountByOrganizationId(orgId, aggregator)	= (aggregator	firstWith ((entry, index)	-> entry."OrganizationUID__c"	    == orgId)).Id
fun translateAccountByName(name, aggregator)			= (aggregator	firstWith ((account, index)	-> account."Name"				    == name))."Id"
fun translateDutyStationByName(name, aggregator)		= (aggregator	firstWith ((entry, index)	-> entry."Name"					    == name)).Id
fun translateExpPlanByExpPlanId(expPlanId, aggregator)	= (aggregator	firstWith ((entry, index)	-> entry."SPM_ExpenditurePlanID__c"	== expPlanId)).Id
fun translateRoleByName(name, aggregator)				= (aggregator	firstWith ((entry, index)	-> entry."Name"					    == name)).Id
fun translateManager(externalId, aggregator)			= (aggregator	firstWith ((entry, index)	-> entry."SPM_ExternalID__c"	    == externalId)).Id
fun translateOwningProject(externalId, aggregator)		= (aggregator	firstWith ((entry, index)	-> entry."SPM_ExternalID__c"	    == externalId)).Id

fun translateContact(externalId, aggregator)			= (aggregator	firstWith ((contact, index)	-> contact."SPM_ExternalID__c"	    == externalId))."Id"
fun translateCountry(externalId, aggregator)			= (aggregator	firstWith ((country, index)	-> country."SPM_ExternalID__c"	    == externalId))."Id"
fun translateLookup(externalId, aggregator)				= (aggregator	firstWith ((entry,   index)	-> entry."SPM_ExternalID__c"	    == externalId)).Id

fun translateRecordType(typeText, aggregator) = 
    if(sizeOf(aggregator) > 1) 
        aggregator[(lower($."Name") contains lower(typeText) )].Id[0]
    else 
    	aggregator[0].Id