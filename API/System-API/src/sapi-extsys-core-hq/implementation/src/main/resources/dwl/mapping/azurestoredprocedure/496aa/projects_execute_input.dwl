%dw 2.0
/*
 * 20250624 - satyam pisal -  input params for the stored procedure
 */
fun jsonWrite(item) = item match {
    case is Array -> "[" ++ joinBy($ map jsonWrite($), ",") ++ "]"
    case is Object -> "{" ++ joinBy($ pluck ("\"" ++ $$ ++ "\":" ++ 
        ($ match {
            case is String -> "\"" ++ ($ replace "\"" with "\\\"") ++ "\""
            case is Object -> jsonWrite($)
            case is Array -> "[" ++ joinBy($ map jsonWrite($), ",") ++ "]"
            else -> $
        })),",") ++ "}"
    case is String -> "\"" ++ ($ replace "\"" with "\\\"") ++ "\""
    else -> $
}
var query = readUrl("classpath://queries/" ++ vars.intId ++ "/" ++ vars.intId ++ "_" ++ vars.transactionName ++ "_process_query.sql", "text/plain")
var constructPayload = payload.details.choices map {
    "ProjectNumber": $.text,
    "ProjectID": $.id
}
output text/plain
---
query replace ":jsonArray" with jsonWrite(constructPayload)