%dw 2.0
/*
 * 20251204 - Paraschiv Marius - add the function about processed data records
 */
fun awardsDataStruct(status, data) = '<br>Number of processed records: ' ++ (status default '') ++ ' Successful Records: ' ++ (data default '')