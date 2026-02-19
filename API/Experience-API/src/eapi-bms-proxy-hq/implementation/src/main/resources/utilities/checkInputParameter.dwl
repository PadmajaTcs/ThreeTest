%dw 2.0
/*
 * Add default values to missing input parameters
 * 20250827 - Aurelia Cadar - Created generic function
 */

fun checkMininalInputParameter(original, defaults) =
  (original filterObject ((value, key) -> !(keysOf(defaults) contains key))) ++
  (defaults mapObject ((value, key) ->
    if (original[key as String] != null) 
      (key): original[key as String]
    else 
      (key): value
  ))