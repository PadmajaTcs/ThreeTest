%dw 2.0
/*
* Error Messages - Mapping error messages
* 20240411 - Marius Paraschiv + Mapping function error messages
* 20240918 - Aurelia Cadar - Verified if error message is String
* 20241014 - Aurelia Cadar - Fixed error
*/
fun errorResponse(messagesErrors) = (
    do {
        var errors = if(typeOf(messagesErrors) ~= "String") messagesErrors else messagesErrors.Envelope.Body.Fault.detail.Validation_Fault
        var messages = if(typeOf(errors) ~= "String") errors else (errors.*Validation_Error map ((item, index) -> {
                message: item.Message,
                detailMessage: item.Detail_Message,
                xpath: item.Xpath
            }) default [])         
    ---
    if (errors != null and !isEmpty(errors))
        messages  
    else
        messagesErrors
       
})