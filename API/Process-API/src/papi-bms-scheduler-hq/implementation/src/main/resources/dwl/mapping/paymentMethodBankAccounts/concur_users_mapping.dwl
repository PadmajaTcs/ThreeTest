%dw 2.0
/*
 * 20240609 - abhishek sonavane - original version - maps request for concur user upsert
 * 20240704 - sai vanukuru - updated mapping for custom 7
 */
output application/json
---
{
    schemas: ["urn:ietf:params:scim:api:messages:2.0:PatchOp"],
    Operations: [
        {
            op: "add",
            value: {
                "urn:ietf:params:scim:schemas:extension:spend:2.0:User": {
                    customData: [
                        {
                            id: "custom6",
                            value:payload.payeeBankEft1
                        },
                        {
                            id: "custom7",
                            value: payload.payeeBankEft2
                        }
                    ]
                }
            }
        }
    ]
}