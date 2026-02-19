%dw 2.0
import some from dw::core::Arrays

output application/json
ns wd urn:com.workday.report/CR_INTH233_Generic_Country_and_Country_Currency_Outbound

var wdInfo = payload[1].payload - "data"
var wdArray = payload[1].payload.data.Report_Data.*Report_Entry
var refmartArray = payload[0].payload.value

fun compareCountryIDs(obj1, obj2) =
    obj1.CODE_ISO_3 == obj2.CountryID

fun compareCurrencyIDs(obj1, obj2) = 
    obj1.CURRENCY_ISO_3 == obj2.CurrencyID

var addFlags = refmartArray map (value, index) ->
    value ++ {
        "erpCountryFlag": if (wdArray some ((item2) -> compareCountryIDs(value, item2))) 1 else 0,
        "erpCurrencyFlag": if (wdArray some ((item2) -> compareCurrencyIDs(value, item2))) 1 else 0
    }

---
wdInfo ++ {
    "data": addFlags map (value) -> {
        countryId: value.CODE_ISO_3,
        countryId2: value.CODE_ISO_2,
        countryId3: value.CODE_ISO_NUMERIC,
        countryIdWho: value.CODE_WHO,
        shortDescriptionEn: value.NAME_SHORT_EN,
        englishDescription: value.NAME_FORMAL_EN,
        adjectivePeople: value.ADJECTIVE_PEOPLE,
        capitalCity: value.CAPITAL_CITY,
        shortDescriptionAr: value.NAME_SHORT_AR,
        arabicDescription: value.NAME_FORMAL_AR,
        shortDescriptionEs: value.NAME_SHORT_ES,
        spanishDescription: value.NAME_FORMAL_ES,
        shortDescriptionFr: value.NAME_SHORT_FR,
        frenchDescription: value.NAME_FORMAL_FR,
        shortDescriptionRu: value.NAME_SHORT_RU,
        russianDescription: value.NAME_FORMAL_RU,
        shortDescriptionZh: value.NAME_SHORT_ZH,
        chineseDescription: value.NAME_FORMAL_ZH,
        whoLegalStatus: value.WHO_LEGAL_STATUS,
        whoLegalTitle: value.WHO_LEGAL_STATUS_TITLE,
        whoLegalNotes: value.WHO_LEGAL_NOTES,
        sovereignIso3: value.SOVEREIGN_ISO_3,
        grpWhoRegion: value.GRP_WHO_REGION,
        grpWhoOffice: value.GRP_WHO_REGION_OFFICE,
        worldbankIncome: value.GRP_WB_INCOME,
        population: value.POP_SMALL,
        currencyCode: value.CURRENCY_ISO_3,
        currencyName: value.TITLE,
        unCurrencyCode: value.CURRENCY_ISO_NUMERIC,
        description: value.DESCRIPTION,
        currencySymbol: value.SYMBOL,
        previousSymbol: value.SYMBOL_BEFORE,
        minAccountableUnit: value.DEC_PLACES,
        erpCountryFlag: value.erpCountryFlag,
        erpCurrencyFlag: value.erpCurrencyFlag,
        erpRegion: (wdArray filter ((item) -> item.CountryID == value.CODE_ISO_3))[0].WorldRegion,
        erpCurrencyId: (wdArray filter ((item) -> item.CountryID == value.CODE_ISO_3))[0].CurrencyID
    }
}
