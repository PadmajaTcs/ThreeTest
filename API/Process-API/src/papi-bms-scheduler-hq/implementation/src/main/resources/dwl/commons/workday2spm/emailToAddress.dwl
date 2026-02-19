%dw 2.0
/*
 * 20250314 - Aurelia Cadar - new condition for int126c workerdata
 * 20250320 - Marius Paraschiv + Update the exchange rates condition regarding spm
 * 20250616 - Marius Paraschiv + Add the expenditure encumbrances condition regarding spm
 * 20250722 - Aurelia Cadar - new conditions for 126c, 365-1 and 366-1
 * 20251009 - Aurelia Cadar - new condition for 327b
 */
output application/json
---
if(vars.integrationid == Mule::p("integrationname.referencedata.customorganizationreferencedata")) vars.globalconfigvariable.Notifications.WD.CustomOrganizationNotificationsToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.referencedata.organizationreferencedata")) vars.globalconfigvariable.Notifications.WD.OrganizationNotificationsToAddress default "" as String splitBy(';') else 
if(vars.integrationid == Mule::p("integrationname.referencedata.jobprofilesreferencedata")) vars.globalconfigvariable.Notifications.WD.JobProfilesNotificationsToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.referencedata.positionsreferencedata")) vars.globalconfigvariable.Notifications.WD.GenericPositionsNotificationsToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.referencedata.unexchangeRatesreferencedata")) vars.globalconfigvariable.Notifications.SPM.ExchangeRatesNotificationsToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.referencedata.gradedemergenciesdata")) vars.globalconfigvariable.Notifications.SPM.GradedEmergenciesNotificationsToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.referencedata.actualsCommitmentsObligations")) vars.globalconfigvariable.Notifications.WD.ActualsCommitmentsObligationsNotificationsToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.referencedata.expenditureencumbrancesreferencedata")) vars.globalconfigvariable.Notifications.SPM.expenditureencumbrancesSpmAndMuleToAddress default "" as String splitBy(';') else 
if(vars.integrationid == Mule::p("integrationname.workerdata")) vars.globalconfigvariable.Notifications.WD.WorkerDataNotificationsToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.workerdatatmp")) vars.globalconfigvariable.Notifications.SPM.workerDataToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.genericorganization")) vars.globalconfigvariable.Notifications.SPM.genericOrganizationToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.genericpositionstmp")) vars.globalconfigvariable.Notifications.SPM.genericPositionsToAddress default "" as String splitBy(';') else
if(vars.integrationid == Mule::p("integrationname.referencedata.travellerProfileSpm")) vars.globalconfigvariable.Notifications.SPM.travelProfilesSpmToAddress default "" as String splitBy(';') else ""