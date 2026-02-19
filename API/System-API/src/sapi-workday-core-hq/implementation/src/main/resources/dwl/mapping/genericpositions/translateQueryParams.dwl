%dw 2.0
output application/json
var staffingStatus = vars.eventQueryParams."staffingStatus" splitBy(",")
var workerType = vars.eventQueryParams."workerType" splitBy(",")
fun mapstaffingStatus (parameter) =
parameter match {
	case "filled" -> "FILLED"
	case "closed" -> "CLOSED"
	case "open" -> "OPEN"
	case "frozen" -> "FROZEN"
	else -> null
	
}
fun mapWorkerType (parameter) =
parameter match {
	case "Employee" -> "EE"
	case "Affiliate" -> "CW"
	else -> null
	
}
---
{
	 staffingStatus: (staffingStatus map mapstaffingStatus ($)) joinBy("!"),
	 workerType: (workerType map mapWorkerType ($)) joinBy("!"),
	 lastFunctionallyUpdated: vars.eventQueryParams.lastFunctionallyUpdated,
	 positionId: vars.eventQueryParams.positionId
}