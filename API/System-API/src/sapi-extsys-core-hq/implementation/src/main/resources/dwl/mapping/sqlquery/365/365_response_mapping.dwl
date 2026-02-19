%dw 2.0
import * from dw::core::Strings
/*
* INT 365 - Organization Daily
* 20241209 - Aurelia Cadar - Create response based on generic template
* 20241216 - Aurelia Cadar - Fixed companyName mapping
* 20250320 - Alex Stan + return page as number
* 20250324 - Alex Stan + use asOf generic flow
*/
output application/json
fun mapRegionToLegacy(regionId) = regionId match {
	case "101" -> p("organization.region.legacy.HQ")
	case "102" -> p("organization.region.legacy.AF")
	case "103" -> p("organization.region.legacy.AM")
	case "104" -> p("organization.region.legacy.EM")
	case "105" -> p("organization.region.legacy.EU")
	case "106" -> p("organization.region.legacy.SE")
	case "107" -> p("organization.region.legacy.WP")
	case "720" -> p("organization.region.legacy.ICC")
	case "730" -> p("organization.region.legacy.UNITAID")
	case "810" -> p("organization.region.legacy.UNAIDS")
	case "410" -> p("organization.region.legacy.SHI")
	case "RC" -> p("organization.region.legacy.RC")
	else -> null
}
fun structRespCostFunds(azureRef, endTime, startTime, structOf) = ( do {
        var coreRef = azureRef map ((resp, inxOf) -> (resp - 'maxRecords' ++ {
        	"regionAlphaCode": mapRegionToLegacy(resp.regionId),
        	"companyName": substring(resp.shortCode,0,2) match {
		        case "RC" -> "IARC"
		        case "AI" -> "UNAIDS"
		        case "CC" -> "ICC"
		        case "UT" -> "UNITAID"
		        else -> "WHO"
    	}
        }) update { 
            case key at .'createdMoment' -> resp.createdMoment.timestamp
            case key at .'lastFunctionallyUpdated' -> resp.lastFunctionallyUpdated.timestamp
            case key at .'dateFrom' -> resp.dateFrom.timestamp
            case key at .'dateTo' -> resp.dateTo.timestamp
        })
        var defaultdate = now()
    ---
    {
        duration: ((endTime default defaultdate) - (startTime default defaultdate)),
        totalRecords: azureRef..maxRecords[0] default 0,
        page: structOf.page as Number,
        pageSize: sizeOf(coreRef),
        totalPages: if(!isEmpty(azureRef..maxRecords[0])) ceil((azureRef..maxRecords[0]) / structOf.pageSize) else 0,
        asOf: vars.asoftimestampfile,
        data: coreRef
    }}
)
---
structRespCostFunds(payload, vars.calculateduration_endTime, vars.calculateduration_startTime, vars.eventQueryParams)
