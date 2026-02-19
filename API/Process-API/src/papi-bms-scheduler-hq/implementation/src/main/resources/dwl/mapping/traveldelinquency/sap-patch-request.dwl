%dw 2.0
output application/json
---
{
    "schemas": [
        "urn:ietf:params:scim:api:messages:2.0:PatchOp"
    ],
    "Operations": [
        {
            "op": "add",
            "value": {
                "urn:ietf:params:scim:schemas:extension:spend:2.0:User": {
                    "customData": [
                        {
                            "id": "custom9",
                            "value": "Y"                         
                        }
                    ]
                }
            }
        }
    ]
}