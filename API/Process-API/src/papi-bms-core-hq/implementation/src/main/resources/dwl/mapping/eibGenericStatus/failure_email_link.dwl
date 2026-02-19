%dw 2.0
output application/json
/*
 * 20250704 - ramya shenoy - inital file drafted for INT-24-2-AA+ and INT-25-2-AA+
 * 20250728 - ramya shenoy - updated tenant to pick from wd response
 * 20250805 - ramya shenoy - updated tenant to pick from os response and email link
 */
var tenant = vars.objStoreResponse[0].objectproperties.tenant
var emailObjects = vars.objStoreResponse[0].objectproperties.eibs filter (eib) -> eib.eibstatus != "Completed" and eib.WDID != null

---
(emailObjects map ((item, index) -> "https://wd3-impl.workday.com/" ++ tenant ++ "/d/search.htmld?q=wid%3A" ++ item.WDID ))[0]