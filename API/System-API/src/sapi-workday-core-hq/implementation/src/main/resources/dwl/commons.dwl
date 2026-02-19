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