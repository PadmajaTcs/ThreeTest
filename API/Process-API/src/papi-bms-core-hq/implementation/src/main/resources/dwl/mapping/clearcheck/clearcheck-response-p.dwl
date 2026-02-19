%dw 2.0
output application/json
/*
 * 20230512 - Blagojche Rajchinoski
 * 20241016 - jerome carton - Pass was not a valid value for WD. I changed it to Mule::p("backgroundcheckIds.Passed")
 */
---
{
  "result" : Mule::p("backgroundcheckIds.Passed")
}