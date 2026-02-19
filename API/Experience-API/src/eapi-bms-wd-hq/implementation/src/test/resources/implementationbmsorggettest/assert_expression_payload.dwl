%dw 2.0
import * from dw::test::Asserts
---
payload must equalTo({
  "response": [
    {
      "organization_id": "1234",
      "org_path": "1234",
      "name": "2022-02-01T00:00:00",
      "org_1": "",
      "org_2": "USD",
      "org_3": "PLN",
      "level": "2022-02-01T00:00:00",
      "org_id_parent": "4.113",
      "short_code": "USD",
      "type": "EUR",
      "type_meaning": "2022-02-01T00:00:00",
      "region": "0.896",
      "country_office": "USD"
    }
  ]
})