%dw 2.0

import underscore, remove, camelize from dw::core::Strings

fun normalizeKeysAndValues(key,value) = do {
    var newKey = (toLowerCammelCase(upper(underscore(key))))
    ---
    (newKey) : standardizeDates(newKey, overrideDefaultValuesToNull(newKey,value))
}
fun toLowerCammelCase(string) = do {
	var snakeCased = ((string remove  "\r" ) remove  "\n") replace  " " with "_"  
	var lowerCamelized = camelize(lower(snakeCased))
	---
	lowerCamelized
}
fun overrideDefaultValuesToNull(key, value) = do {
    var isOverridingKey = ["managerFullName","managerPersonId","managerEmailAddress"] contains(key) 
    var hasDefaultValue = ((value as Number default null ) == 999999) default false
    ---
    if (isOverridingKey and hasDefaultValue) null else value
}

fun standardizeDates(key, value) = do {
    var keysInFormatDdMmmYyyy = ["contractEndDate", "entryOnDutyWho", "contractStartDate", "entryOnDutyUn", "retirementDate"]
    var keysInDatetime = ["effectiveEndDate", "effectiveStartDate", "dateFrom", "dateTo"]
    ---
    if (keysInFormatDdMmmYyyy contains key)
        (value as Date { format: "dd-MMM-yyyy"} default null ) as Date default null
    else if(keysInDatetime contains key)
        value as Date default null
    else value
}

//Defaults to false if both date are missing
fun isBetweenDates(startDateOriginalFormat, endDateOriginalFormat) = do {
    var startDate = startDateOriginalFormat as Date default null
    var endDate   = endDateOriginalFormat as Date default null
    ---
    if( isEmpty(startDate) and isEmpty(endDate) )
        false
    else
        ( (startDate default ((now()  - |P1D|) as Date)) <  (now() as Date) ) 
        and 
        ( (endDate default ((now() + |P1D|) as Date)) >= (now() as Date) )
}