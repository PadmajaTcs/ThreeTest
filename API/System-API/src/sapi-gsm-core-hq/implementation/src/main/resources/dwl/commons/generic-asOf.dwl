%dw 2.0
/*
* Generic function asOf based on one param
* 20250325 - Marius Paraschiv + Create a version of generic function to generate asOf
*/
output application/json
fun commonAsOfStruct(events: Object) = ( do {
    fun reference(generic) = generic filterObject (refs, lvl) -> !(lvl ~= 'asOf' 
        or lvl ~= 'system' or lvl ~= 'page' or isBlank(refs) or refs == 'null') 
    ---
    if (events != null) reference(events mapObject ((init, point) -> (point): init) orderBy ((v, k) -> 
       ((k scan /^[A-Za-z]+$/)[0][0] default 0) as String)) else null
})
--- 
dw::core::Binaries::toBase64(valuesOf(commonAsOfStruct(vars.eventQueryParams)) joinBy '')