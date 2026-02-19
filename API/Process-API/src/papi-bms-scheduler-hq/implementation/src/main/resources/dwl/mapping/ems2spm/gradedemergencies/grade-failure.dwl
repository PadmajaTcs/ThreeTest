%dw 2.0
/*
 * INT352 - Mapping error spm
 * 20241112 - Marius Paraschiv - Create error spm for graded emergencies
 * 20251020 - Marius Paraschiv + Adjust the mapping for spm emergencies action
 */
output application/json
---
{
    notificationcategory: "Error",
    IntegrationID:  "352",
    IntegrationAction: "ems2 to spm",
    Messageinfo: "Error from scheduler for Spm",
    MessageDetails: (error.description default ""),
    TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
    filename: "/papi-bms-scheduler-hq/src/main/mule/ems2spm/syncEmergencies.xml",
    MessageUniqueId: "3ab09eba-3946-46c1-91ca-0d73483d3016"
}