%dw 2.0
import * from dw::core::Strings
output application/json
/*
 * 20250624 - soumallya dutta - inital file drafted for Azure DB Generic
 */
fun camalizeObject (object) = object mapObject ( (value,key, index) -> (camelize(lower(key))) : value)
---
if(typeOf(payload) contains "Object")
    camalizeObject(payload)
else
    (payload map (i,v) -> 
        camalizeObject(i) 
    default [])