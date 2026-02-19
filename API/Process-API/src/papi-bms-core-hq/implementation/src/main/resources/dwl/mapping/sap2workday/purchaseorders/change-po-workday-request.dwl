/*
 * 20240611 Aurelia Cadar - Changed mapping for Spend_Category_ID
 * 20240612 Aurelia Cadar - Updated mapping
 */
%dw 2.0
output application/xml
import * from dw::core::Strings
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
fun mapExpenseType(expenseType) = expenseType match {
    case "Hotel paid by WHO" -> "Accomodation"
    case "Airfare paid by WHO" -> "Transport"
    case "Rail paid by WHO" -> "Transport"
    else -> "PERDIEM"
}
fun mapCompany(company) = (company first 2) match {
    case "AI" -> "CO-AI"
    case "UT" -> "CO-UT"
    case "RC" -> "CO-RC"
    case "CC" -> "CO-CC"
    else -> "CO-WHO"
}
fun mapOrderType(expenseType) = expenseType match {
    case "Hotel paid by WHO" -> "Travel_System_Hotel_Reservations"
    case "Airfare paid by WHO" -> "Travel_System_Transport_Reservations"
    case "Rail paid by WHO" -> "Travel_System_Transport_Reservations"
    else -> "Travel_System_Traveller_Expenses"
}

fun mapSpendCategory(expenseCode) = expenseCode match {
    case "Duty Travel" -> "54010"
    case "Conference Staff Travel" -> "54010"
    case "Study Visit" -> "53310"
    else -> "50030"
}

fun mapCustomWorktag9(expenseCode, typeCode)  = 
	if((expenseCode == "Duty Travel" or expenseCode == "Conference Staff Travel") and typeCode == "Individuals") "Travel: Staff"
	else if((expenseCode == "Duty Travel" or expenseCode == "Conference Staff Travel") and typeCode == "NSMP") "Travel: Non-Staff"
	else if (expenseCode == "Study Visit") "Fellowship"
	else "Staff Costs: Supplementary"
	
fun groupByCPTG(data) = data groupBy ($.project ++ '_' ++ $.topTask ++ "_" ++ $.grant) pluck ((key, value, index) -> key) map {
    transactionAmount: ($.*transactionAmount reduce ((val, acc=0) -> acc + val)) as String {format: "0.00"},
    project: $[0].project,
    topTask: $[0].topTask,
    wpTask: $[0].wpTask,
    grant: $[0].grant,
    currency: $[0].currency,
    expenseType: $[0].expenseType,
    exchangeRate: $[0].exchangeRate,
    poType: $[0].poType
}
var existingPO = vars.purchaseOrderDetails.Envelope.Body.Get_Purchase_Orders_Response.Response_Data.*Purchase_Order filter $.Purchase_Order_Data.Purchase_Order_Type_Reference.*ID[?($.@"type" == "Order_Type_Reference_ID")][0] == mapOrderType(payload.data[0].expenseType.name)
var poNumber = existingPO.Purchase_Order_Reference.*ID[?($.@"type" == "External_PO_Number")][0]
---
{
    env#Envelope: {
        env#Header: {
            wsse#Security @("env:mustUnderstand":"1"): {
                "wsse:UsernameToken": {
                    "wsse:Username": "",
                    "wsse:Password": ""
                }
            }
        },
        env#Body: {
            wd#Submit_Purchase_Order_Change_Order_Request @("wd:Add_Only":"true","wd:version": "v42.0"): {
                wd#Business_Process_Parameters: {
                    wd#Auto_Complete: true
                },
                wd#Purchase_Order_Change_Order_Data: {
                	wd#Purchase_Order_Reference: {
                		wd#ID @("wd:type":"Document_Number"): existingPO.Purchase_Order_Data.Document_Number
                	},
                    wd#Change_Order_Reference_ID: "TR_" ++ mapExpenseType(payload.data[0].expenseType.name) ++ "_" ++ vars.travelRequestId ++ "_" ++ (now() as String {format: "yyyyMMdd24HHMMSS"}),
                    wd#Submit: true,
                    wd#Change_Order_Reason_Reference: {
                    	wd#ID @("wd:type":"Reason_Code_ID"): "Quantity Change"
                    },
                    wd#Change_Order_Reason_Comments: "Change in Quantity",
                    wd#Purchase_Order_Type_Reference: {
                        wd#ID @("wd:type":"Order_Type_Reference_ID"): mapOrderType(payload.data[0].expenseType.name)
                    },
                    wd#Buyer_Reference: {
                        wd#ID @("wd:type":"Employee_ID"): "S301691"
                    },
                    wd#External_PO_Number: "TR_" ++ mapExpenseType(payload.data[0].expenseType.name) ++ "_" ++ vars.travelRequestId,
                    wd#Document_Date: vars.travelRequestDetails.startDate,
                    wd#Payment_Terms_Reference: {
                        wd#ID @("wd:type":"Payment_Terms_ID"): "Immediate"
                    },
                    wd#Currency_Reference: {
                        wd#ID @("wd:type":"Currency_ID"): vars.travelRequestDetails.totalApprovedAmount.currency
                    },
                    wd#Memo: vars.travelRequestDetails.custom8.code,
                    wd#Change_Order_Service_Line_Data: existingPO.Purchase_Order_Data.*Service_Line_Data
					map {
					    wd#Purchase_Order_Line_Reference: {
                    		wd#ID @("wd:type":"Purchase_Order_Line_ID"): $.Service_Order_Line_ID
                    	},
                    	wd#Cancel_PO_Line: true
					},
                    wd#Change_Order_Service_Line_Data: groupByCPTG(payload.data) map (line, index) -> {
                    	
                        wd#Line_Company_Reference: {
                        	wd#ID @("wd:type":"Company_Reference_ID"): mapCompany(vars.travelRequestDetails.custom1.code)
                        },
                        wd#Description: p('wd.purchaseorder.descriptionChangePO'),
                        wd#Resource_Category_Reference: {
                            wd#ID @("wd:type":"Spend_Category_ID"): "Staff_Cost_Supplementary" //mapSpendCategory(vars.travelRequestDetails.custom8.code)
                        },
                        wd#Extended_Amount: line.transactionAmount,
                        wd#Start_Date: vars.travelRequestDetails.startDate,
                        wd#End_Date: vars.travelRequestDetails.endDate,
                        wd#Worktags_Reference: {
                            wd#ID @("wd:type":"Organization_Reference_ID"): line.topTask
                        },
                        wd#Worktags_Reference: {
                            wd#ID @("wd:type":"Organization_Reference_ID"): line.wpTask
                        },
                        wd#Worktags_Reference: {
                            wd#ID @("wd:type":"Project_ID"): line.project
                        },
                        wd#Worktags_Reference: {
                            wd#ID @("wd:type":"Grant_ID"): line.grant
                        },
                        wd#Worktags_Reference: {
                            wd#ID @("wd:type":"Custom_Worktag_3_ID"): "3rd_party"
                        }
//                        wd#Worktags_Reference: {
//                            wd#ID @("wd:type":"Custom_Worktag_9_ID"): mapCustomWorktag9(vars.travelRequestDetails.custom8.code, vars.travelRequestDetails.custom5.code)
//                        }
                    }
                }

            }
        }
    }
}