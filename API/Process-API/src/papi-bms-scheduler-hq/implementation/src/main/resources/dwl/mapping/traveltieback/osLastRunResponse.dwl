%dw 2.0
/*
* 20250725 - Aurelia Cadar 
*/
output application/json
fun timeRunObj(updateRef, timeRef) = {(if (!isBlank(updateRef)) {
    data: (updateRef >> "CET") as DateTime }
else {
    data: if (!isBlank(timeRef))
            (timeRef >> "CET") as DateTime
        else
            (now() >> "CET") as DateTime
        }
    )
}
---
timeRunObj(vars.lastUpdateParam, payload.objectproperties.lastdatetimerun[0]).data