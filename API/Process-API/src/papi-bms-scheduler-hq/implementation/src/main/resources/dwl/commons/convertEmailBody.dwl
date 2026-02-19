%dw 2.0
output text/plain
/*
 * File: src/main/resources/dwl/commons/convertEmailBody.dwl
 * original version ?
 * 20240524 - jerome carton - removed bold for Details and fix extra characters < and >
 * 20240531 - jerome carton - added application id
 * 20241031 - jerome carton - updated Application id and added created datetime
 * 20250613 - Aurelia Cadar - created instance variable for dynamically passing the integration specific instance name
 * 20250828 - jerome carton - default ApplicationId and added user.name
 * 20250904 - Marius Paraschiv - add a new instance regarding the gsm tenant  
 */
var ApplicationId = if (isEmpty(vars.eventHeaders.'original_client_id'))
						(vars.eventHeaders.'client_id' default "undefined")
					else
						vars.eventHeaders.'original_client_id' default "undefined"
/*
 * When a new instance type is needed, add here a new condition
 */
var instance = if(!isEmpty(vars.emailContentdetails.WorkdayTenant) and vars.emailContentdetails.WorkdayTenant != 'n/a') ("Workday Tenant:  <strong>" ++ (vars.emailContentdetails.WorkdayTenant default "") ++ "</strong><br>")
	else if(!isEmpty(vars.emailContentdetails.OracleInstance) and vars.emailContentdetails.OracleInstance != 'n/a') ("Oracle eBS Instance:  <strong>" ++ (vars.emailContentdetails.OracleInstance default "") ++ "</strong><br>")
	else if(!isEmpty(vars.emailContentdetails.GsmTenant) and vars.emailContentdetails.GsmTenant != 'n/a') ("Gsm Tenant:  <strong>" ++ (vars.emailContentdetails.GsmTenant default "") ++ "</strong><br>")
	else ""
---
"Notification Category: <strong>" ++ (vars.emailContentdetails.notificationcategory default "") ++ "</strong><br>
<br>
<strong><u>Integration details</u>:</strong><br>
Integration ID: <strong>" ++ (vars.emailContentdetails.IntegrationID default "") ++ "</strong><br>
Integration Action:  <strong>" ++ (vars.emailContentdetails.IntegrationAction default "") ++ "</strong><br>"
++ instance ++ "
<br>
" ++ (vars.emailContentdetails.TransactionDetails default "") ++
"<br>--------------------------------------------------------------<br><br><strong><u>" ++
(vars.emailContentdetails.notificationcategory default "") ++ " Message</u>:</strong><br>
" ++ (vars.emailContentdetails.Messageinfo default "") ++ "<br>
<br>
<strong><u>Details</u>:</strong><br>" ++ (vars.emailContentdetails.MessageDetails default "") ++
"<br><br>--------------------------------------------------------------<br>MessageID: " ++ (vars.emailContentdetails.MessageUniqueId default "") ++
"<br>CorrelationID: " ++ (correlationId default "") ++
"<br>environment: " ++ Mule::p('mule.env') ++ 
"<br>File: " ++ (vars.emailContentdetails.filename default "") ++
"<br>Application id:" ++ (ApplicationId default "")++
"<br>System/Personal User:" ++ (p('user.name') default "")++
"<br>Created on:" ++ now() ++ "<br>"
