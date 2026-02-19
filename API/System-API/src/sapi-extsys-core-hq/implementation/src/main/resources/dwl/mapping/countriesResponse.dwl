%dw 2.0
/*
* INT 341 - Mapping file Countries
* 20240426 - Marius Paraschiv + Mapping the payload to JSON Output
* 20240619 - Marius Paraschiv + Update response of function for countries
*/
output application/json
fun getCountriesUndss(getCountriesRef) = {
    countries: getCountriesRef map (item, index) -> {
        countryCode: item.CountryCode,
        shortName: item.ShortName,
        longName: item.LongName,
        nationality: item.Nationality,
        unloCodeName: item.UNLOCODEName,
        uNCode3: item.UNCode3,
        dSSCode3: item.DSSCode3,
        isoCode2: item.IsoCode2,
        isoCode3: item.IsoCode3,
        uRLMaps: item.URLMaps,
        latitude: item.Latitude,
        longitude: item.Longitude,
        statusId: item.StatusId,
        cities: item.Cities,
        sites: item.Sites,
        designatedAreas: item.DesignatedAreas,
        directories: item.Directories,
        zones: item.Zones,
        premises: item.Premises,
        accountType: item.AccountType,
        active: item.Active,
        updateDate: item.UpdateDate,
        updateUser: item.UpdateUser
    }
}
---
flatten(vars.result + getCountriesUndss(payload.Countries).countries default [])