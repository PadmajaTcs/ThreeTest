%dw 2.0
output application/json
import firstWith from dw::core::Arrays
ns wd urn:com.workday.report/CR__NT126_Employee_E-mails
---
(payload.wd#Report_Data.*wd#Report_Entry firstWith ((worker, index) -> worker.primaryWorkEmail == vars.eventQueryParams.emailAddress)).wd#Employee_ID