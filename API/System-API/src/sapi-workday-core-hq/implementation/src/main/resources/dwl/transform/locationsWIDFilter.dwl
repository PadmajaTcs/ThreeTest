%dw 2.0
output text/plain
/*
* Select the WID in function of the equivalent string 
* 2023-08-21 + Dario Diaz + Select the WID in function of the equivalent string to make the correct call
* 2024-06-19 Aurelia Cadar changed mapping to allow multiple values
* 2024-06-20 Aurelia Cadar changed mapping from wid to reference Id
*/
fun maplocationWID(locationUsage) = locationUsage match {
	case 'Training Room' -> "TRAINING ROOM"
	case 'Extended Enterprise Affiliation' -> "EXTENDED ENTERPRISE AFFILIATION"
	case 'Ship-To' -> "SHIP-TO"
	case 'Housing' -> "HOUSING"
	case 'Off-Site Recruiting' -> "OFFSITE RECRUITING"
	case 'Job Posting' -> "JOB POSTING"
	case 'Payroll Tax' -> "PAYROLL TAX"
	case 'Par' -> "PAR"
	case 'Instructional' -> "INSTRUCTIONAL"
	case 'Campus' -> "CAMPUS"
	case 'Inventory' -> "INVENTORY"
	case 'Work Space' -> "WORK SPACE"
	case 'Business Asset' -> "BUSINESS ASSET"
	case 'Business Site' -> "BUSINESS SITE"
	else -> ""
}
---
(vars.eventQueryParams.locationUsage splitBy (",") map maplocationWID($)) joinBy ("!")




