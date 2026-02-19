%dw 2.0
output application/json 
import * from dw::core::Arrays
ns wd urn:com.workday/workersync
---
payload.wd#Worker_Sync.*wd#Worker filter ($.Personal.Email_Data.Email_Address == vars.eventQueryParams.emailAddress)