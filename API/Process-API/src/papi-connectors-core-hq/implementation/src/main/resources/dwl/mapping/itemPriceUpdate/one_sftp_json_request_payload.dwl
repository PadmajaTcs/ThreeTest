%dw 2.0
/*
 * 20250722 - snehith pabba -  initial file drafted for INT-1043
 */
output application/json
---
{
  "xmldotreadyfilerequired": "no",
  "intid": "INT" ++ (vars.eventQueryParams.intId as String),
  "notifyOnSuccess" : vars.globalconfigvariable.Notifications.itemPriceUpdate.notifyOnSuccess,
  "notifyOnError" : vars.globalconfigvariable.Notifications.itemPriceUpdate.notifyOnError,
  "notifyOnWarning" : vars.globalconfigvariable.Notifications.itemPriceUpdate.notifyOnWarning,
  "isExpiredAfterMinutes": vars.globalconfigvariable.Notifications.itemPriceUpdate.isExpiredAfterMinutes,
  "sendNotificationEveryMinutes": vars.globalconfigvariable.Notifications.itemPriceUpdate.sendNotificationEveryMinutes,
  "files": [
  {
     "name": vars.fileName
  }
  ]
}