output application/json
/*
 * 20240604 - satyam pisal - original version - prepares bulk job input payload for int1049
 */
var whoSupplierId = Mule::p('cvent.properties.customFieldIds.whoSupplierId')
var wdIntegrationStatus = Mule::p('cvent.properties.customFieldIds.wdIntegrationStatus')
---
{
    data: flatten(payload map [{
        pathParams: {
            id: $.cventId,
            customFieldId: whoSupplierId
        },
        dataRecord: {
            id: whoSupplierId,
            value: [$.vendorId]
        }
    },
     {
        pathParams: {
            id: $.cventId,
            customFieldId: wdIntegrationStatus
        },
        dataRecord: {
            id: wdIntegrationStatus,
            value: [$.supplierStatus]
        }
    }]),
    description: "Update All Contact Custom Fields",
    url: "/contacts/{id}/custom-fields/{customFieldId}/answers",
    operation: "PUT"
}