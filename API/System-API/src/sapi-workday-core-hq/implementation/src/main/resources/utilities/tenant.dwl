%dw 2.0
var regex = "who[0-9]+"
/*
* Transform the Aggregated Response
* 2024-03-06 - Leonardo Fernandes - Map the payload to final output
*/
fun tenantImpl(path: String, records: Number, startTime: DateTime, data: Object| Array<Object>) = do {
    
    var pathSplit = path splitBy '/'
    var pathResult = pathSplit filter (item) -> item matches regex
    ---
    {
        "records": records,
        "tenant": (pathResult default []) [0],
        "duration": (now() - (startTime default now())),
        "data": data
    }
    
}