%dw 2.0
var MAX_DATE_IN_SALESFORCE = "4000-12-31" as Date

//Add any other SPM specific date rule
fun normalizeSpmDate(currentEndDate)	=
	 if((isEmpty(currentEndDate) or currentEndDate as Date) < MAX_DATE_IN_SALESFORCE) 
	 	currentEndDate
	 else 
	 	MAX_DATE_IN_SALESFORCE
	 
	 	
fun normalizeSpmStringValue(currentStringValue)	= currentStringValue replace "'" with "\'" default null
		