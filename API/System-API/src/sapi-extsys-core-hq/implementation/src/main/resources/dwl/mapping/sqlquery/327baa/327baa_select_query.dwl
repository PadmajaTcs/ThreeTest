%dw 2.0
output application/json
---
{
        query: "select [email.value], [active], [name.familyName], [name.givenName], [name.middleName], [employeeNumber], [id] from [int327].[MS_User]",
        params: {}
}