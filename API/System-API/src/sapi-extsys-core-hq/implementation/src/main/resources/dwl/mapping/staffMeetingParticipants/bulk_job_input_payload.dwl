output application/json
/*
 * 20240619 - satyam pisal - original version - prepares bulk job input payload for int481aa
 */
var affiliation = Mule::p('cvent.properties.customFieldIds.affiliation')
var costCenter = Mule::p('cvent.properties.customFieldIds.costCenter')
var dateOfBirthCustom = Mule::p('cvent.properties.customFieldIds.dateOfBirthCustom')
var dutyStation = Mule::p('cvent.properties.customFieldIds.dutyStation')
var entity = Mule::p('cvent.properties.customFieldIds.entity')
var correspondenceLanguage = Mule::p('cvent.properties.customFieldIds.languageOfCorrespondence')
var position = Mule::p('cvent.properties.customFieldIds.position')
var region = Mule::p('cvent.properties.customFieldIds.region')
var status = Mule::p('cvent.properties.customFieldIds.status')
var supplierType = Mule::p('cvent.properties.customFieldIds.supplierType')
var title = Mule::p('cvent.properties.customFieldIds.titlePrefix')
var travelerCapacity = Mule::p('cvent.properties.customFieldIds.travelerCapacity')
var unitName = Mule::p('cvent.properties.customFieldIds.unitName')
var wdIntegrationStatus = Mule::p('cvent.properties.customFieldIds.wdIntegrationStatus')
var whoSupplierId = Mule::p('cvent.properties.customFieldIds.whoSupplierId')
var supplierEmailId = Mule::p('cvent.properties.customFieldIds.whoTravelManagerEmail')
var fundedTraveler = Mule::p('cvent.properties.customFieldIds.fundedTraveler')
---
{
    data: flatten(payload map [{
        pathParams: {
            id: $.cventId,
            customFieldId: affiliation
        },
        dataRecord: {
            id: affiliation,
            value: [($.affiliation) if($.affiliation != null)]
        }
    },
    {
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
            customFieldId: dateOfBirthCustom
        },
        dataRecord: {
            id: dateOfBirthCustom,
            value: [($.dateOfBirth) if($.dateOfBirth != null)]
        }
    },
    {
        pathParams: {
            id: $.cventId,
            customFieldId: dutyStation
        },
        dataRecord: {
            id: dutyStation,
            value: [($.dutyStation) if($.dutyStation != null)]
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
            customFieldId: correspondenceLanguage
        },
        dataRecord: {
            id: correspondenceLanguage,
            value: [($.correspondenceLanguage) if($.correspondenceLanguage != null)]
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
            customFieldId: title
        },
        dataRecord: {
            id: title,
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
    },
    {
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
            customFieldId: supplierEmailId
        },
        dataRecord: {
            id: supplierEmailId,
            value: [($.supplierEmailId) if($.supplierEmailId != null)]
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
    }
    ]),
    description: "Update All Contact Custom Fields",
    url: "/contacts/{id}/custom-fields/{customFieldId}/answers",
    operation: "PUT"
}