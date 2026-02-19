%dw 2.0
import * from dw::test::Asserts
---
payload must equalTo({
  "status": "200",
  "response": {
    "response": [
      {
        "person_id": "1234",
        "staff_number": "1234",
        "title": "2022-02-01T00:00:00",
        "fistname": "",
        "lastname": "USD",
        "middlename": "PLN",
        "fullname": "2022-02-01T00:00:00",
        "emailaddress": "4.113",
        "phone": "USD",
        "org_id": "EUR",
        "position_title": "2022-02-01T00:00:00",
        "major_office": "0.896",
        "country": "USD",
        "duty_station": "PLN",
        "entry_onduty_who": "2022-02-01T00:00:00",
        "contract_start": "2022-02-01T00:00:00",
        "contract_end": "2022-02-02T00:00:00"
      }
    ]
  }
})