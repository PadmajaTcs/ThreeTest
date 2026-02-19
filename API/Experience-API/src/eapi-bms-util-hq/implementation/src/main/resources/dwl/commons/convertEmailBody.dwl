%dw 2.0
output text/plain
/*
 * 20240623 - satyam pisal - original version - generic email template that can be used across integrations
 * 20240729 - snehith pabba - Added failed file path
 * 20250828 - jerome carton - This should be moved to common. I have added the default ApplicationId and added user.name
 */
var ApplicationId = if (isEmpty(vars.eventHeaders.'original_client_id'))
						(vars.eventHeaders.'client_id' default "undefined")
					else
						vars.eventHeaders.'original_client_id' default "undefined"
---
"Notification Category: <strong>" ++ (vars.emailContentDetails.notificationCategory default "") ++ "</strong><br>
<br>
<strong><u>Integration details</u>:</strong><br>
Integration ID: <strong>" ++ (vars.emailContentDetails.integrationId default "") 
++ "</strong><br>" ++
"Integration Action:  <strong>" ++ (vars.emailContentDetails.integrationAction default "") 
++ "</strong><br><br>"
++ (vars.emailContentDetails.transactionDetails default "") ++
"<br>--------------------------------------------------------------<br><br><strong><u>" ++
(vars.emailContentDetails.notificationCategory default "") ++ " Message</u>:</strong><br>
" ++ (vars.emailContentDetails.messageInfo default "") 
++ "<br><br>" ++
"<strong><u>Details</u>:</strong><br>" ++ (vars.emailContentDetails.messageDetails default "") ++
"<br><br>--------------------------------------------------------------<br>" ++
"MessageID: " ++ (vars.emailContentDetails.messageUniqueId default "") ++
"<br>CorrelationID: " ++ (correlationId default "") ++
"<br>environment: " ++ Mule::p('mule.env') ++ 
"<br>File: " ++ (vars.emailContentDetails.fileName default "") ++
"<br>Application id:" ++ (ApplicationId default "")++
"<br>System/Personal User:" ++ (p('user.name') default "")++
"<br>Created on:" ++ now() ++ "<br>"