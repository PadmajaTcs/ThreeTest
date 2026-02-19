///*
// * 20240611 Aurelia Cadar - Changed mapping for Spend_Category_ID
// * 20240612 Aurelia Cadar - Updated mapping
// * 20240619 Aurelia Cadar - Added issue option tag
// */
//%dw 2.0
//output application/xml
//import * from dw::core::Strings
//ns env http://schemas.xmlsoap.org/soap/envelope/
//ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
//ns wd urn:com.workday/bsvc
//fun mapExpenseType(expenseType) = expenseType match {
//    case "Hotel paid by WHO" -> "Accomodation"
//    case "Airfare paid by WHO" -> "Transport"
//    case "Rail paid by WHO" -> "Transport"
//    case "Train paid by WHO" -> "Transport"
//    else -> "PERDIEM"
//}
//fun mapCompany(company) = (company first 2) match {
//    case "AI" -> "CO-AI"
//    case "UT" -> "CO-UT"
//    case "RC" -> "CO-RC"
//    case "CC" -> "CO-CC"
//    else -> "CO-WHO"
//}
//fun mapOrderType(expenseType) = expenseType match {
//    case "Hotel paid by WHO" -> "Travel_System_Hotel_Reservations"
//    case "Airfare paid by WHO" -> "Travel_System_Transport_Reservations"
//    case "Rail paid by WHO" -> "Travel_System_Transport_Reservations"
//    case "Train paid by WHO" -> "Travel_System_Transport_Reservations"
//    else -> "Travel_System_Traveller_Expenses"
//}
//fun mapSpendCategory(expenseCode, typeCode) =
//    if((expenseCode == "Duty Travel" or expenseCode == "Conference Staff Travel") and typeCode == "Individual Supplier") "Staff_Cost_Travel"
//	else if((expenseCode == "Duty Travel" or expenseCode == "Conference Staff Travel") and typeCode != "Individual Supplier") "Non_Staff_Cost_Travel"
//	else if (expenseCode == "Study Visit") "SER_019"
//	else "Staff_Cost_Supplementary"
//
//fun mapSupplierId(poType) = poType match {
//    case "Transport" -> p('wd.purchaseorder.supplier.transport')
//    case "Hotel" -> p('wd.purchaseorder.supplier.hotel')
//    else -> p('wd.purchaseorder.supplier.perdiem')
//}
//fun mapCustomWorktag9(expenseCode)  = 
//	if (expenseCode == "Study Visit") "MSC083"
//	else "Staff Costs: Supplementary"
//	
//fun mapPurposeCode(purposeCode) = if(purposeCode == "170") "3rd_party" else "WHO_use"
//	
//fun groupByCPTG(data) = data groupBy ($.project ++ '_' ++ $.topTask ++ "_" ++ $.grant) pluck ((key, value, index) -> key) map {
//    transactionAmount: ($.*transactionAmount reduce ((val, acc=0) -> acc + val)) as String {format: "0.00"},
//    project: $[0].project,
//    topTask: $[0].topTask,
//    wpTask: $[0].wpTask,
//    grant: $[0].grant,
//    currency: $[0].currency,
//    expenseType: $[0].expenseType,
//    exchangeRate: $[0].exchangeRate,
//    poType: $[0].poType
//}
//---
//{
//    env#Envelope: {
//        env#Header: {
//            wsse#Security @("env:mustUnderstand":"1"): {
//                "wsse:UsernameToken": {
//                    "wsse:Username": "",
//                    "wsse:Password": ""
//                }
//            }
//        },
//        env#Body: {
//            wd#Submit_Purchase_Order_Request @("wd:Add_Only":"true","wd:version": "v42.0"): {
//                wd#Business_Process_Parameters: {
//                    wd#Auto_Complete: true
//                },
//                wd#Purchase_Order_Data: {
//                    wd#Purchase_Order_ID: "TR_" ++ mapExpenseType(payload.data[0].expenseType.name) ++ "_" ++ vars.travelRequestDetails.requestId,
//                    wd#Submit: true,
//                    wd#Company_Reference: {
//                        wd#ID @("wd:type":"Company_Reference_ID"): mapCompany(vars.travelRequestDetails.custom1.code)
//                    },
//                    wd#Supplier_Reference: {
//                        wd#ID @("wd:type":"Supplier_ID"): if(vars.poType == "Traveller") vars.userDetails."urn:ietf:params:scim:schemas:extension:enterprise:2.0:User".employeeNumber else mapSupplierId(vars.poType)
//                    },
//                    wd#Purchase_Order_Type_Reference: {
//                        wd#ID @("wd:type":"Order_Type_Reference_ID"): mapOrderType(payload.data[0].expenseType.name)
//                    },
//                    wd#Buyer_Reference: {
//                        wd#ID @("wd:type":"Employee_ID"): p('wd.purchaseorder.employeeId')
//                    },
//                    wd#External_PO_Number: "TR_" ++ mapExpenseType(payload.data[0].expenseType.name) ++ "_" ++ vars.travelRequestId,
//                    wd#Document_Date: vars.travelRequestDetails.startDate,
//                    wd#Payment_Terms_Reference: {
//                        wd#ID @("wd:type":"Payment_Terms_ID"): "Immediate"
//                    },
//                    wd#Currency_Reference: {
//                        wd#ID @("wd:type":"Currency_ID"): vars.travelRequestDetails.totalApprovedAmount.currency
//                    },
//                     wd#Issue_Option_Reference: {
//                        wd#ID @("wd:type":"Purchase_Order_Issue_Option_ID"): "External"
//                    },
//                    wd#Memo: vars.travelRequestDetails.custom8.code,
//                    wd#Service_Line_Replacement_Data: groupByCPTG(payload.data) map (line, index) -> {
//                        wd#Line_Number: index + 1,
//                        wd#Description: vars.travelRequestDetails.custom8.code ++ " for " ++ vars.travelRequestDetails.custom5.code,
//                        wd#Resource_Category_Reference: {
//                            wd#ID @("wd:type":"Spend_Category_ID"): mapSpendCategory(vars.travelRequestDetails.custom8.code, vars.travelRequestDetails.custom5.code)
//                        },
//                        wd#Extended_Amount: line.transactionAmount,
//                        wd#Start_Date: vars.travelRequestDetails.startDate,
//                        wd#End_Date: vars.travelRequestDetails.endDate,
//                        wd#Budget_Date: vars.travelRequestDetails.startDate,
//                        wd#Worktags_Reference: {
//                            wd#ID @("wd:type":"Custom_Organization_Reference_ID"): line.topTask
//                        },
//                        wd#Worktags_Reference: {
//                            wd#ID @("wd:type":"Custom_Organization_Reference_ID"): line.wpTask
//                        },
//                        wd#Worktags_Reference: {
//                            wd#ID @("wd:type":"Project_ID"): line.project
//                        },
//                        wd#Worktags_Reference: {
//                            wd#ID @("wd:type":"Grant_ID"): line.grant
//                        },
//                        wd#Worktags_Reference: {
//                            wd#ID @("wd:type":"Custom_Worktag_3_ID"): mapPurposeCode(vars.travelRequestDetails.custom6.code)
//                        },
//                       (wd#Worktags_Reference: {
//                            wd#ID @("wd:type":"Custom_Worktag_9_ID"): "MSC083"
//                        }) if (vars.travelRequestDetails.custom8.code == "Study Visit")
//                    }
//                }
//
//            }
//        }
//    }
//}