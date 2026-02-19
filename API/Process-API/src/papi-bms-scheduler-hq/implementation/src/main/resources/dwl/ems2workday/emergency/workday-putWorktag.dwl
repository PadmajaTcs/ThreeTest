/*
 * 20240912 - Aurelia Cadar - Updated mapping
 */
%dw 2.0
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
fun mapLatestGrade(latestGrade) = latestGrade match {
	case "Grade 1" -> "G1"
	case "Grade 2" -> "G2"
	case "Grade 3" -> "G3"
	case "Ungraded" -> "Ungraded"
	case "Protracted 2" -> "P2"
	case "Protracted 1" -> "P1"
	case "Protracted 3" -> "P3"
	else -> "Ungraded"
}
---
 {
	env#Envelope: {
		env#Header: {
			wsse#Security @(env#mustUnderstand: "1"): {
				wsse#UsernameToken: {
					wsse#Username: p('workday.emergency.user'),
					wsse#Password: p('secure::workday.emergency.password')
				}
			}
		},
		env#Body: {
			wd#Put_Related_Worktags_for_Worktag_Request @(wd# version: "v40.2"): {
				wd#Related_Worktags_Data @(wd#Replace_All: "1"): { wd#Related_Worktag_Reference: {
                    wd#ID @(wd#"type": "Organization_Reference_ID"): "EMS2_Emergency_" ++ vars.forEachPayload.id default ""
                },
                    wd#Related_Worktags_by_Type_Data: {
                        wd#Worktag_Type_Reference: {
                            wd#ID @(wd#"type" : "Worktag_Type_ID"): "CUSTOM_WORKTAG_4"
                        }
                    ,
                    wd#Default_Worktag_Data:{
                        wd#Default_Worktag_Reference:{wd#ID @(wd#"type" : "Custom_Worktag_4_ID"): mapLatestGrade(vars.forEachPayload.latestgradetext)}},
                        wd#Allowed_Worktag_Data:{
                        wd#Allowed_Worktag_Reference:{
                        wd#ID @(wd#"type": "Custom_Worktag_4_ID"): mapLatestGrade(vars.forEachPayload.latestgradetext)}}
                    }
					}
				
			}
		}
	}
    }
 