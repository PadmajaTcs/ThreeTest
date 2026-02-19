%dw 2.0
output text/plain
---
"Dear Colleague,<br>
<br>
Kindly note that Expense Report (ER) for " ++ payload.REQUEST_ID ++ " has not been submitted online and " ++ daysBetween(payload.END_DATE, now()) ++ " days have passed since the travel end date (return date as per TR). Your travel request will be classified as delinquent after 90 days after the travel end date and will result in payroll recovery of full amount paid in above subject TR. Once recovery is made, there is no way to claim the recovered amount back again – the recovery is final. TCs submitted later than 90 days after travel end date will not be processed, even if they are submitted and approved.<br> 
<br>
Action needed:<br>
Please submit your travel claim online to avoid delinquency and recovery from your payslip.<br>
Kindly ensure to upload the required supporting documents to the travel claim in GSM.<br>
<br>
Reference:<br>
You may refer to the Information Note 07/2017 with subject “Changes in Duty Travel Policy effective 1st February 2017” for more details on the most important changes in the duty travel policy. Alternatively, you are encouraged to read the full text of the policy (Chapter VII) in the eManual.<br>
Please note that the requirement for travel claims submission are mandatory for duty travels and statutory travels irrespective of either lump sum or organization assisted travel options selected.<br>
<br>
Thank you.<br>
<br>
NOTE: This is a computer generated message and do not require signature. Please do not reply to this mail. Contact your admin assistant for further assistance.
<br>
"
