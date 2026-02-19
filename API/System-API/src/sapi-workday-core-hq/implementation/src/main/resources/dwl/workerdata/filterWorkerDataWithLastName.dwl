%dw 2.0
output application/json
import * from dw::core::Arrays
ns wd urn:com.workday/workersync
---
payload.wd#Worker_Sync.*wd#Worker filter ($.Personal.Name_Data.Last_Name == vars.eventQueryParams.lastName)