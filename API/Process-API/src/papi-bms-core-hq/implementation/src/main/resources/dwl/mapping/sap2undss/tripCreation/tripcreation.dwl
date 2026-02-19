%dw 2.0
/*
* INT 346 - Mapping file Trip Creation
* 20240613 - Marius Paraschiv + Mapping payload travel request
* 20240625 - Marius Paraschiv + Add situation with times from requests
* 20240916 - Marius Paraschiv + Update mapping fields based on new business requirement
* 20250827 - Marius Paraschiv + Update mapping fields regarding itinerary and status
* 20250930 - Marius Paraschiv + Apply new changes request for transport details mapping
* 20251006 - Marius Paraschiv + Add new requirements for traveler contacts map reference
*/
import * from dw::core::Arrays
fun tripCreationStruct(requestsRef, accomodRef, usersRef, expenseRef, workerSap, initScrRef) = (
    do {
        var travel = accomodRef.TravelRequests[0]
        var email = usersRef.emails[0].value
        var addPoints = {
            ProfilePrimaryEmail: email,
            Remarks: requestsRef.name,
            StatusId: 6
        }
        var addReq = {
            "TravelRequestId": travel.TravelRequestId,
            "ProfilePrimaryEmail": travel.ProfilePrimaryEmail,
            "Remarks": travel.Remarks,
            "StatusId": travel.StatusId,
        }
        fun address(traveler) = {
            "AddressLine": traveler.custom13.value,
            "CityId": traveler.custom4.code
        }
        var transaction = {
            "TravelerContacts": expenseRef orderBy $.transactionDate filter ($.custom13.value != null and $.expenseType.id == '01069') map (profile, indOfs) -> {
                "Address": address(profile),
                "ItineraryId": travel.Itineraries[indOfs].ItineraryId,
                "Name": profile.custom12.value,
                "PeriodFrom": profile.transactionDate as Date,
                "PeriodTo": profile.custom9.value,
                "Remarks": profile.businessPurpose,
                "TravelerId": travel.Travelers[0].TravelerId
        }}        
        fun expenses(code) = code match {
            case air if (Mule::p("346.properties.air") contains air) -> '1'
            case bat if (Mule::p("346.properties.boat") contains bat) -> '2'
            case car if (Mule::p("346.properties.car") contains car) -> '3'
            case ral if (Mule::p("346.properties.rail") contains ral) -> '4'
            else -> null
        }
        var contacts = {
            "TravelerContacts": expenseRef filter ($.custom13.value != null) map (profile, indOfs) -> {
                "Address": address(profile),
                "ItineraryId": travel.Itineraries[indOfs].ItineraryId,
                "Name": profile.custom12.value,
                "PeriodFrom": profile.transactionDate as Date,
                "PeriodTo": profile.custom9.value,
                "Remarks": travel.Remarks,
                "TravelerId": travel.Travelers[0].TravelerId
        }}
    ---
    workerSap match {
        case 'subScr' -> {"TravelRequests": [(addReq ++ contacts - 'TravelerContacts') update {
            case .StatusId -> 1
        }]}
        case 'travel' -> { TravelRequests: [{
            travel: {
                Itineraries: expenseRef filter ($.custom2.code != null) map ((itinerary, indexOfItin) -> {
                    DepartureCityId: itinerary.custom2.code,
                    DepartureDate: itinerary.custom9.value,
                    ArrivalCityId: itinerary.custom4.code,
                    ArrivalDate: itinerary.transactionDate as Date,
                    ItineraryLeg: indexOfItin + 1,
                    InTransit: 0,
                    OfficialBusiness: 1,
                    Purpose: requestsRef.name,
                    Remarks: (requestsRef.requestId default '') ++ '-' ++ (requestsRef.name default ''),
                    TransportDetails: [{ 
                        Remarks: requestsRef.name,
                        Model: itinerary.custom11.value,
                        TransportModeId: expenses(itinerary.custom5.code),
                        TransportNo: itinerary.custom11.value
                    }]
            })} ++ { Travelers: [{
                Driver: 0,
                MissionLeader: 0,
                ProfilePrimaryEmail: email,
                Remarks: requestsRef.name
        }]} ++ addPoints }].travel}
        case 'accommod' -> {"TravelRequests": [addReq ++ {
            TravelerContacts: slice(transaction.TravelerContacts map ((tnrt, pts) -> {
                Address: tnrt.Address, ItineraryId: tnrt.ItineraryId, Name: tnrt.Name,
                PeriodFrom: transaction.TravelerContacts.PeriodFrom[pts],
                PeriodTo: transaction.TravelerContacts.PeriodTo[pts + 1],
                Remarks: tnrt.Remarks, TravelerId: tnrt.TravelerId
            }), 0, sizeOf(transaction.TravelerContacts) - 1) default [] ++ 
            (drop(transaction.TravelerContacts, sizeOf(transaction.TravelerContacts) - 1) map ((split, part) -> split update {
                case .PeriodFrom -> split.PeriodTo case .PeriodTo -> split.PeriodFrom
            }))
        }]}
        case 'scrSub' -> {
            "Filters": {"TravelRequestId": initScrRef.TravelRequestValidationResults[0].TravelRequestId},
            "Blocks": {
                "Travelers": true,
                "Itineraries": true,
                "TravelerContacts": false
        }}
        else -> null 
    }
})