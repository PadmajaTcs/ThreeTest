%dw 2.0
/*
* INT 187 - Mapping file sync emergency grade
* 20251020 - Marius Paraschiv + Mapping the payload data for emergency grades
* 20251105 - Marius Paraschiv + Update the function with additional constraints for unexpected errors
*/
import * from dw::core::Periods
fun emergencyGradeStruct(emergency: Object, occurence: String, running: Any) = ( do {
    ns env http://schemas.xmlsoap.org/soap/envelope/
    ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
    ns wd urn:com.workday/bsvc
    var grade = Mule::p('Emergencies.int187.properties.grades') splitBy(',')
    var protect = Mule::p('Emergencies.int187.properties.protects') splitBy(',')
    var referance = Mule::p('Emergencies.int187.properties.emergency') ++ (emergency.id default '')
    fun grades(spectre) = spectre match {
        case enter if (grade contains enter) -> enter
        case protect if (grade contains protect) -> Mule::p('Emergencies.int187.properties.ungraded')
        case 'Grade 3 child' -> Mule::p('Emergencies.int187.properties.grade3') else -> Mule::p('Emergencies.int187.properties.ungraded') }
    fun headers(points) = {
        env#Header: {
            wsse#Security @(env#mustUnderstand: "1"): {
                wsse#UsernameToken: {
                    wsse#Username: Mule::p('workday.emergency.user'),
                    wsse#Password: Mule::p('secure::workday.emergency.password')
        }}
    }}
    var worktags = Mule::p('Emergencies.int187.properties.worktags') splitBy(',')
    var grading = { "query":
        "{  occurrencehistorys(filter: {occurrencetype: 2, modifieddate_gt:\"emergencydate\"})
        {    
            enddate startdate occurrencename
            id latestgradetext iscurrent modifieddate
            emergencygrades(limitItems: 1, sortBy: {field:
        \"startdate\", direction: \"DESC\"})
                { startdate}
            }
        }",   "variables":null,   "operationName":null
    }
    fun upsert(org) = env#Envelope: headers(emergency) ++ { 
        env#Body: {
            wd#Organization_Add_Update @(wd#version: 'v44.1'): {
                wd#Organization_Data: {
                    wd#Organization_Reference_ID: referance,
                    wd#Integration_ID_Data: {
                        wd#ID @(wd#System_ID: 'EMS2'): referance
                    },
                    wd#Organization_Name: emergency.occurrencename,
                    wd#Availability_Date: emergency.emergencygrades.startdate reduce $$,
                    wd#Organization_Type_Reference: {
                        wd#Organization_Type_Name: worktags[0]
                },		
                wd#Organization_Subtype_Reference: {
                    wd#Organization_Subtype_Name: worktags[0]
                },
                wd#Organization_Visibility_Reference: {
                    wd#Organization_Visibility_Name: worktags[1]
        }}}
    }}
    fun inactiv(activ) = env#Envelope: headers(emergency) ++  {
        env#Body: { 
            wd#Organization_Inactivate @(wd#version: 'v44.1'): {
                wd#Organization_Reference_Data: {
                    wd#Integration_ID_Reference: {
                    	wd#ID @(wd#System_ID: 'EMS2'): referance
                }},
                wd#Organization_Inactivate_Data @(wd#Effective_Date: emergency.enddate + days(1)): ''
    }}}
    fun reactiv(react) = env#Envelope: headers(emergency) ++ {
        env#Body: { 
            wd#Reactivate_Organization_Request @(wd#version: 'v44.1'): {
                wd#Organization_Reference: {
                    wd#ID @(wd#'type': 'Organization_Reference_ID'): referance
        }}
    }}
    fun organization(rest) = env#Envelope: headers(emergency) ++  {
        env#Body: {
            wd#Get_Organizations_Request @(wd#version: 'v44.1'): {
                wd#Request_References: {
                    wd#Organization_Reference: {
                        wd#ID @(wd#'type': 'Organization_Reference_ID'): referance
                }},
                wd#Response_Filter: {
                    wd#Page: 1, wd#Count: 1
        }}
    }}
    fun worktag(grade) = env#Envelope: headers(emergency) ++ {
        env#Body: {
            wd#Put_Related_Worktags_for_Worktag_Request @(wd#version: 'v44.1'): {
                wd#Related_Worktags_Data @(wd#Replace_All: "0"): {
                    wd#Related_Worktag_Reference: {
                        wd#ID @(wd#'type': 'Organization_Reference_ID'): referance
                    },
                    wd#Related_Worktags_by_Type_Data: {
                        wd#Worktag_Type_Reference: {
                            wd#ID @(wd#'type':"Worktag_Type_ID"): worktags[2]
                        },
                        wd#Default_Worktag_Data: {
                            wd#Default_Worktag_Reference: {
                                wd#ID @(wd#'type': 'Custom_Worktag_4_ID'): grades(emergency.latestgradetext)
                        }},
                        wd#Allowed_Worktag_Data: {
                            wd#Allowed_Worktag_Reference: {
                                wd#ID @(wd#'type': 'Custom_Worktag_4_ID'): grades(emergency.latestgradetext)
                    }}
            }}
    }}}
    ---
    occurence match {
        case 'idents' -> upsert(emergency) case 'points' -> inactiv(emergency)
        case 'refacts' -> reactiv(emergency) case 'obtains' -> organization(emergency)
        case 'transforms' -> worktag(emergency) case 'timing' -> grading update {
            case .query -> grading.query replace 'emergencydate' with running}
        else -> env#Envelope: 'No data parameter'
}})
fun accGradedEmergencies(emergencies, types, message) = ( do {
    if (emergencies != null) {
        id: emergencies.id, occurrencename: emergencies.occurrencename,
        action: types[0], status: types[1], error: message default ''
    }                       
    else null
})
fun timing(time) = time as String {format: "dd-MMM-yyyy HH:mm:ss"}
fun timeRunObj(updateRef, timeRef) = {(if (!isBlank(updateRef)) {
    data: timing(updateRef >> 'CET')}
else {
    data: if (!isBlank(timeRef)) timing(timeRef >> 'CET')
        else timing(now() >> 'CET')
})}
fun countingDataStruct(occurrence) = ( do {
	var message = Mule::p('Emergencies.int187.properties.messages') splitBy(',')
    fun status(action: String) = if(occurrence is Array) sizeOf(occurrence filter ((trs) -> trs.status == action)) else 0
    var all = if(occurrence is Array) sizeOf(occurrence) else 0
    var adds = status('success') default 0 var errs = status('failure') default 0
    var spectre = "<strong><u>Transaction details</u>: </strong><br>
        Total: " ++ all ++ "<br> Success: " ++ adds ++ "<br> Failed: " ++ errs ++ "<br>
    <br>"
    ---
    {
        data: spectre,
        part: if(sizeOf(occurrence) != 0 and !isEmpty(occurrence) and (occurrence != null)) 
            if (adds == all and !([adds, all] contains 0)) message[0]
            else if (errs == all and !([errs, all] contains 0)) message[1]
            else message[2]
        else 'Informative - No records'
}})
