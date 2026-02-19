%dw 2.0
output application/json
import * from dw::core::Strings
---
payload map{
    "level1":{
        "WID": $.dsId,
        "shortCode": substring($.dsId, 0,3),
        "value": $.countryName
    },
    "level2": {
        "WID": $.dsId ++ "-" ++ $.dsName,
        "shortCode": $.dsId,
        "value": $.dsName
    }
}