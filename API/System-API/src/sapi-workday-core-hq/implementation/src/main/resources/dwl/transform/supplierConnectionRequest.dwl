%dw 2.0
/*
* INT 329 - Create order invoice request body
* 20240617 - Marius Paraschiv + Mapping the payload to xml for supplier connection
* 20240704 - Marius Paraschiv + Update password mapping
*/
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
output application/xml
fun supplierConnection(supplierRef) = (
    do {
        var supplierCon = payload.connectionId
     ---
    if (supplierRef != null)
    {
        env#Envelope @(
                'xmlns:xsd': 'http://www.w3.org/2001/XMLSchema',
                'xmlns:wsse': 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd'
                ): 
            {
                'env:Header': {
                'wsse:Security' @('env:mustUnderstand': '1'): {
                'wsse:UsernameToken': {
                    'wsse:Username': Mule::p('workday.supplierconnections.username'),
                    'wsse:Password' @('Type': 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText'): Mule::p('secure::workday.supplierconnections.password')
                }
            }
        },
        'env:Body': 
            'wd:Get_Remit_To_Supplier_Connections_Request' @('xmlns:wd': 'urn:com.workday/bsvc',
                'wd:version': 'v42.0'
            ): {
                'wd:Request_References': {
                    'wd:Supplier_Reference': {
                        'wd:ID' @('wd:type': 'Supplier_ID'): supplierCon
                    }
                },
                'wd:Response_Filter': {
                    'wd:As_Of_Effective_Date': now() as Date,
                    'wd:As_Of_Entry_DateTime': now(),
                    'wd:Page': 1,
                    'wd:Count': 100,
                },
                'wd:Response_Group': {
                    'wd:Include_Reference': true
                }
            }
        }} 
    
    else
        null
})

---
supplierConnection(payload)

