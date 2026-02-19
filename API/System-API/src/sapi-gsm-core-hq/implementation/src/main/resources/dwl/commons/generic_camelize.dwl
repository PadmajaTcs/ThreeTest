%dw 2.0
/*
* Generic function for camelize the output 
* 20250808 - Marius Paraschiv + Create a version of generic function to camelize the output
* 20250820 - Marius Paraschiv + Update the name of generic camelize function
*/
output application/json
import * from dw::core::Strings
import every from dw::core::Arrays
fun genericCamelize(data) = ( do {
    fun camalizeObject(infos: Object) = infos mapObject ((value, key, index) -> (camelize(lower(key))) : value)
    ---
    if (typeOf(data) contains 'Object') 
        camalizeObject(data)
    else if(typeOf(data) contains 'Array')
        if(data every (typeOf($) contains Number)) data else data map (int, ver) -> camalizeObject(int) 
    else 
        camelize(lower(data))
})
---
genericCamelize(payload)
