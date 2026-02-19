import substring from dw::core::Strings
output application/json
/*
 * 20240609 - satyam pisal - original version - prepares bulk job input payload for int1049
 */
var wdIntegrationStatus = Mule::p('cvent.properties.customFieldIds.wdIntegrationStatus')
var wdIntegrationStatusError = Mule::p('cvent.properties.customFieldIds.wdIntegrationStatusError')
fun statusValue (flag) = if(flag == "P") "Pending Supplier Approval"
							else if (flag == "F") "Integration Error"
							else if(flag == "FD") "Duplicate Supplier"
							else ""
---
{
    data: flatten(payload map [{
        pathParams: {
            id: $.cventId,
            customFieldId: wdIntegrationStatus
        },
        dataRecord: {
            id: wdIntegrationStatus,
            value: [statusValue($.statusFlag)]
        }
    },
     ({
        pathParams: {
            id: $.cventId,
            customFieldId: wdIntegrationStatusError
        },
        dataRecord: {
            id: wdIntegrationStatusError,
            value: [substring($.errorMessage, 0, 255)]
        }
    }) if(!isEmpty($.errorMessage))
    ]),
    description: "Update All Contact Custom Fields",
    url: "/contacts/{id}/custom-fields/{customFieldId}/answers",
    operation: "PUT"
}