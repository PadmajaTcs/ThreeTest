%dw 2.0
/*
 * 20240620 - abhishek sonavane - original version - maps request for concur user upsert
 */
output application/json
var delinquentFlag = payload.delinquentFlag
---
{
  schemas: [
    "urn:ietf:params:scim:api:messages:2.0:PatchOp"
  ],
  Operations: [
    {
      op: "add",
      value: {
        "urn:ietf:params:scim:schemas:extension:spend:2.0:User": {
          customData: [
            {
              id: "custom9",
              value: if (delinquentFlag == "N") "" else delinquentFlag
            }
          ]
        }
      }
    }
  ]
}
