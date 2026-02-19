%dw 2.0
/*
 20250621 - soumallya dutta - input params for insert Azure db 
 20250625 - soumallya dutta - input params for insert Azure db 
 20250702 - soumallya dutta - updated eventWID , date formats
 20250703 - soumallya dutta - modified eventWID binary format to string
*/
import * from dw::core::Binaries
output application/json
---
payload map {
  "integrationID": $.integrationID ,
  "batchID": $.batchID,
  "eventWID": $.eventWID,
  "gsmStatus": $.gsmStatus,
  "wdStatus": $.wdStatus,
  "processFlag": $.processFlag,
  "manualEntry": $.manualEntry,
  "attribute1": $.attribute1 default null,
  "attribute2": $.attribute2 default null,
  "attribute3": $.attribute3 default null,
  "attribute4": $.attribute4 default null,
  "attribute5": $.attribute5 default 	null,
  "attribute6": $.attribute6 default null,
  "attribute7": $.attribute7 default null,
  "attribute8": $.attribute8 default null,
  "attribute9": $.attribute9 default null,
  "attribute10": $.attribute10 default null,
  "creationDatetime": $.creationDatetime ,
  "lastUpdateTime": $.lastUpdateTime
}


    