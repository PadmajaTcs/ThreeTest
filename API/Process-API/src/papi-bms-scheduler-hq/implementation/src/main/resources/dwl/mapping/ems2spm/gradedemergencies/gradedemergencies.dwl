%dw 2.0
output application/java
/*
 * INT352 - Mapping file
 * 20241112 - Marius Paraschiv - Create mapping for graded emergencies
 * 20250930 - Marius Paraschiv + Add extra parentheses for match case array scenarios
 * 20251003 - Marius Paraschiv + Update the data type format for grade parameter 
 * 20251023 - Marius Paraschiv + Update the functions mapping with data properties
 */
fun getSpmGrade(grade: Any): String =
(grade) match {
    case 'Protracted 3' -> Mule::p('Emergencies.int352.properties.protected3')
    case 'Grade 2' -> Mule::p('Emergencies.int352.properties.grade2')
    case 'Protracted 2' -> Mule::p('Emergencies.int352.properties.protected2')
    case 'Grade 1' -> Mule::p('Emergencies.int352.properties.grade1')
    case 'Protracted 1' -> Mule::p('Emergencies.int352.properties.protected1')
    case level if ((Mule::p('Emergencies.int352.properties.grades') splitBy(',')) contains level) -> Mule::p('Emergencies.int352.properties.grade3')
    case occurrence if ((Mule::p('Emergencies.int352.properties.others') splitBy(',')) contains occurrence) -> Mule::p('Emergencies.int352.properties.nongrade')
    else -> Mule::p('Emergencies.int352.properties.nongrade')
}
fun getSpmEmergency(emergency: Any): String =
(emergency) match {
    case grid if ((Mule::p('Emergencies.int352.properties.gradesall') splitBy(',')) contains grid) -> Mule::p('Emergencies.int352.properties.acute')
    case entity if ((Mule::p('Emergencies.int352.properties.protracts') splitBy(',')) contains entity) -> Mule::p('Emergencies.int352.properties.protracted')
    case grade if ((Mule::p('Emergencies.int352.properties.othersall') splitBy(',')) contains grade) -> ' '
    else -> Mule::p('Emergencies.int352.properties.elsepoint')
}
---
{
    SPM_ExternalID__c: if(!isBlank(payload.id)) Mule::p('Emergencies.int352.properties.emergency') ++ payload.id else null,
    Name: payload.occurrencename,
    SPM_EmergencyGradeLevel__c: getSpmGrade(payload.latestgradetext),
    SPM_EmergencyType__c: getSpmEmergency(payload.latestgradetext)
}