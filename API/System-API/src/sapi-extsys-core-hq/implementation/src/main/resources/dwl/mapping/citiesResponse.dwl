%dw 2.0
/*
* INT 341 - Mapping file Cities
* 20240426 - Marius Paraschiv + Mapping the payload to JSON Output
* 20240619 - Marius Paraschiv + Update response of function for cities
* 20240625 - Marius Paraschiv + Add subdivision to the city name
* 20240724 - Marius Paraschiv + Add brackets for city with subdivision
*/
output application/json

fun citiesRes(citiesRef) = (
    do {
        fun addDivision(divisionRef) = {
            cityName: if (divisionRef.SubdivisionName != null) 
                divisionRef.CityName ++ ' {' ++ divisionRef.SubdivisionName ++ '}'
            else
                divisionRef.CityName
        }
    ---
    if (citiesRef != null) {
        cities: citiesRef map (item, index) -> {
            cityId: item.CityId,
            countryCode: item.CountryCode,
            cityName: addDivision(item).cityName,
            locationCodeDss: item.LocationCodeDSS,
            locationUnloCode: item.LocationUNLOCODE,
            originalName: item.OriginalName,
            nameWoDiacritics: item.NameWoDiacritics,
            subdivisionId: item.SubdivisionId,
            subdivisionCode: item.SubdivisionId,
            subdivisionName: item.SubdivisionName,
            statusCode: item.StatusCode,
            latitude: item.Latitude,
            longitude: item.Longitude,
            capitals: item.Capitals,
            phaseAreaId: item.PhaseAreaId,
            accountType: item.AccountType,
            active: item.Active,
            updateDate: item.UpdateDate,
            updateUser: item.UpdateUser
        }
    }
    else
        null
})
---
flatten(vars.result + citiesRes(payload.Cities).cities default [])

