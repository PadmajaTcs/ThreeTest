%dw 2.0
output application/json
---
if(vars.po.poType == "Traveller PO") vars.createdPO update {
	case .Traveller -> payload.Envelope.Body.Submit_Purchase_Order_Response.Purchase_Order_Reference.*ID[?($.@"type" == "External_PO_Number")][0]
} else if(vars.po.poType == "Transport PO") vars.createdPO update {
	case .Transport -> payload.Envelope.Body.Submit_Purchase_Order_Response.Purchase_Order_Reference.*ID[?($.@"type" == "External_PO_Number")][0]
} else vars.createdPO update {
	case .Hotel -> payload.Envelope.Body.Submit_Purchase_Order_Response.Purchase_Order_Reference.*ID[?($.@"type" == "External_PO_Number")][0]
}