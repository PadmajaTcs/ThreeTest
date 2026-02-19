%dw 2.0

import * from dwl::transform::OrgFunctions

output application/json
---
payload map ( (entry, index) ->
    entry mapObject ( normalizeKeysAndValues($$, $))
    orderBy ($$)
)