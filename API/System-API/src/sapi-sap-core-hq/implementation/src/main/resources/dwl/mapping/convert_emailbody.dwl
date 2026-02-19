%dw 2.0
output text/plain
/*
 * 20250821 - initial draft
 * 20250828 - jerome carton - I'm not sure why this was created instead of using convertEmailBody.dwl, anyway I'm adding the same change: default ApplicationId and added user.name
 */
var ApplicationId = if (isEmpty(vars.eventHeaders.'original_client_id'))
						(vars.eventHeaders.'client_id' default "undefined")
					else
						vars.eventHeaders.'original_client_id' default "undefined"
---
"Notification Category: <strong>" ++ (vars.emailContentdetails.notificationCategory default "") ++ "</strong><br>
<br>
<strong><u>Integration details</u>:</strong><br>
Integration ID: <strong>" ++ (vars.emailContentdetails.integrationId default "") ++ "</strong><br>
Integration Action:  <strong>" ++ (vars.emailContentdetails.integrationAction default "") ++ "</strong><br>
<br>
" ++ (vars.emailContentdetails.transactionDetails default "") ++
"<br>--------------------------------------------------------------<br><br><strong><u>" ++
(vars.emailContentdetails.notificationCategory default "") ++ " Message</u>:</strong><br>
" ++ (vars.emailContentdetails.messageInfo default "") ++ "<br>
<br>
<strong><u>Details</u>:</strong><br>" ++ (vars.emailContentdetails.messageDetails default "") ++
"<br><br>--------------------------------------------------------------<br>MessageID: " ++ (vars.emailContentdetails.messageUniqueId default "") ++
"<br>CorrelationID: " ++ (correlationId default "") ++
"<br>environment: " ++ Mule::p('mule.env') ++ 
"<br>File: " ++ (vars.emailContentdetails.fileName default "") ++
"<br>Application id:" ++ (ApplicationId default "")++
"<br>System/Personal User:" ++ (p('user.name') default "")++
"<br>Created on:" ++ now() ++ "<br>"
