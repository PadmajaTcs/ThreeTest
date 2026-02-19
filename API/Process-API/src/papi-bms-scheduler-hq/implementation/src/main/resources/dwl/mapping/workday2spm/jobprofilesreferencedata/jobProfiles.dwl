%dw 2.0
/*
 * INT174 - mapping file
 * 20240412 - Marius Paraschiv - Updated mapping based on object
 */
output application/java

fun getSpmGrade(grade: String): String =
(grade) match {
    case 'D_1' -> 'D1'
    case 'D_2' -> 'D2'
    case 'GS1' -> 'G1'
    case 'GS1A' -> 'G1-A'
    case 'GS1B' -> 'G1-B'
    case 'GS2' -> 'G2'
    case 'GS3' -> 'G3'
    case 'GS4' -> 'G4'
    case 'GS5' -> 'G5'
    case 'GS6' -> 'G6'
    case 'GS7' -> 'G7'
    case 'I_1' -> 'I1'
    case 'I_2' -> 'I2'
    case 'NOA' -> 'NO-A'
    case 'NOB' -> 'NO-B'
    case 'NOC' -> 'NO-C'
    case 'NOD' -> 'NO-D'
    case 'NOE' -> 'NO-E'
    case 'P_1' -> 'P1'
    case 'P_2' -> 'P2'
    case 'P_3' -> 'P3'
    case 'P_4' -> 'P4'
    case 'P_5' -> 'P5'
    case 'P_6' -> 'P6'
    case 'T_1' -> 'T1'
    case 'T_2' -> 'T2'
    case 'T_3' -> 'T3'
    case 'T_4' -> 'T4'
    case 'T_5' -> 'T5'
    case 'UG_1' -> 'UG1'
    case 'UG_2' -> 'UG2'
    case 'UG_3' -> 'UG3'
    else -> ''
}
var jobProfileRef = {
    'Name': payload.JobProfileName,
    'SPM_Active__c': payload.ActiveFlag as Boolean,
    'SPM_ExternalID__c': payload.referenceID,
}
---

if(payload.CompGrade.ID != null and !isEmpty(getSpmGrade(payload.CompGrade.ID) default {}))   
	jobProfileRef ++ 'SPM_Grade__c': getSpmGrade(payload.CompGrade.ID)
else 
	jobProfileRef ++ 'SPM_Grade__c': null

