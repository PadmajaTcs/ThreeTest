output application/json
/*
 * 20240612 - sai vanukuru - original version - prepares bulk job input payload for int1052
 * 20240626 - sai vanukuru - changes done to pass empty array if we receive null from GSM
 * 20240711 - sai vanukuru - updated suppliertype mapping
 * 20240711 - sai vanukuru - added wdIntegrationStatus for update scenario
 */
var whoSupplierId = Mule::p('cvent.properties.customFieldIds.whoSupplierId')
var wdIntegrationStatus = Mule::p('cvent.properties.customFieldIds.wdIntegrationStatus')
var supplierType = Mule::p('cvent.properties.customFieldIds.supplierType')
var costCenter = Mule::p('cvent.properties.customFieldIds.costCenter')
var department = Mule::p('cvent.properties.customFieldIds.department')
var entity = Mule::p('cvent.properties.customFieldIds.entity')
var position = Mule::p('cvent.properties.customFieldIds.position')
var region = Mule::p('cvent.properties.customFieldIds.region')
var titlePrefix = Mule::p('cvent.properties.customFieldIds.titlePrefix')
var travelerCapacity = Mule::p('cvent.properties.customFieldIds.travelerCapacity')
var status = Mule::p('cvent.properties.customFieldIds.status')
var unitName = Mule::p('cvent.properties.customFieldIds.unitName')
var fundedTraveler = Mule::p('cvent.properties.customFieldIds.fundedTraveler')
---
{data:flatten(payload map (if($.action == "update")[{
        pathParams: {
            id: $.cventId,
            customFieldId: supplierType
        },
        dataRecord: {
            id: supplierType,
            value: [($.supplierType) if($.supplierType != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: wdIntegrationStatus
        },
        dataRecord: {
            id: wdIntegrationStatus,
            value: ["Supplier Approved"]
        }
    }]  else if($.action == "delete"){
        pathParams: {
            id: $.cventId,
            customFieldId: wdIntegrationStatus
        },
        dataRecord: {
            id: wdIntegrationStatus,
            value: ["Supplier Deactivated"]
        }
    } else if($.action == "create")[{
        pathParams: {
            id: $.cventId,
            customFieldId: costCenter
        },
        dataRecord: {
            id: costCenter,
            value: [($.costCenter) if($.costCenter != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: department
        },
        dataRecord: {
            id: department,
            value: [($.department) if($.department != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: entity
        },
        dataRecord: {
            id: entity,
            value: [($.entity) if($.entity != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: position
        },
        dataRecord: {
            id: position,
            value: [($.position) if($.position != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: region
        },
        dataRecord: {
            id: region,
            value: [($.region) if($.region != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: status
        },
        dataRecord: {
            id: status,
            value: [($.status) if($.status != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: supplierType
        },
        dataRecord: {
            id: supplierType,
            value: [($.supplierType) if($.supplierType != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: titlePrefix
        },
        dataRecord: {
            id: titlePrefix,
            value: [($.title) if($.title != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: travelerCapacity
        },
        dataRecord: {
            id: travelerCapacity,
            value: [($.travelerCapacity) if($.travelerCapacity != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: unitName
        },
        dataRecord: {
            id: unitName,
            value: [($.unitName) if($.unitName != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: wdIntegrationStatus
        },
        dataRecord: {
            id: wdIntegrationStatus,
            value: [($.wdIntegrationStatus) if($.wdIntegrationStatus != null)]
        }
    },{
        pathParams: {
            id: $.cventId,
            customFieldId: whoSupplierId
        },
        dataRecord: {
            id: whoSupplierId,
            value: [($.whoSupplierId) if($.whoSupplierId != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: fundedTraveler
        },
        dataRecord: {
            id: fundedTraveler,
            value: [($.fundedTraveler) if($.fundedTraveler != null)]
        }
    }] else [])),
    description: "Update All Contact Custom Fields",
    url: "/contacts/{id}/custom-fields/{customFieldId}/answers",
    operation: "PUT"
}