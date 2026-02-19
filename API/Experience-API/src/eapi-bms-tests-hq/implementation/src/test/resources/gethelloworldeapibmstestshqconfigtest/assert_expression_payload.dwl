%dw 2.0
import * from dw::test::Asserts
---
payload must equalTo({
  "status": "200",
  "message": "HELLO WORLD",
  "href": "",
  "data": {
    "description": "Hello World Message",
    "href": ""
  }
})