%dw 2.0
output application/json
/*
 * 20250603 - sai vanukuru - inital file drafted for INT-293AA+
 */
---
{
   "sourceId": payload.piKey,
   "typeObject": p('sapconcur.properties.paymentMethods.typeObject'),
   "data":
     {
       "listId": p('sapconcur.properties.paymentMethods.listId'),
       "shortCode": payload.piKey,
       "value": payload.paymentMethod
     }
}