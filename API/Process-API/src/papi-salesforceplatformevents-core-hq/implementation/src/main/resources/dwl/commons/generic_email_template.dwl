%dw 2.0
output text/plain
/*
 * 20250901 - sakshi chaurasia - intial draft - generic email template that can be used across integrations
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