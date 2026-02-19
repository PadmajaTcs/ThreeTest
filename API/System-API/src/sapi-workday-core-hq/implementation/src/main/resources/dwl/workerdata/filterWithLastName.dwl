%dw 2.0
output application/json
import * from dw::core::Arrays
ns wd urn:com.workday/workersync
---
payload.Worker_Sync.*Worker filter ($.Personal.Name_Data.Last_Name == payload.objectproperties.lastName[0])