%dw 2.0
output application/java
---
flatten (payload groupBy $.TO_CURRENCY
 mapObject ((value, key) ->
    (key):value map ( (item, index) -> do {
            if(index == 0)
                value[index] default ""
            else if(item.CONVERSION_RATE != value[index+1].CONVERSION_RATE)
                value[index + 1] default ""
            else ""
        } ) filter($) != ""
) pluck $ )