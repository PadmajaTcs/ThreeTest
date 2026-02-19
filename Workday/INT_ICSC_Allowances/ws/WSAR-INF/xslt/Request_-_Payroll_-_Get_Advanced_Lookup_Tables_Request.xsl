<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions" exclude-result-prefixes="xs" version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    
    <xsl:template match="Update">
        <env:Envelope
            xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
                <wd:Get_Advanced_Lookup_Tables_Request
                    xmlns:wd="urn:com.workday/bsvc"
                    wd:version="v42.0">
                    <wd:Request_References>
                        <wd:Advanced_Lookup_Table_Reference>
                            <wd:ID wd:type="Advanced_Lookup_Table_ID">{LookupTableID}</wd:ID>
                        </wd:Advanced_Lookup_Table_Reference>
                    </wd:Request_References>
                    <wd:Response_Filter>
                        <wd:As_Of_Effective_Date>{EffectiveDate}</wd:As_Of_Effective_Date>
                    </wd:Response_Filter>
                    <wd:Response_Group>
                        <wd:Include_Reference>true</wd:Include_Reference>
                    </wd:Response_Group>
                </wd:Get_Advanced_Lookup_Tables_Request>
            </env:Body>
        </env:Envelope>
        
    </xsl:template>
</xsl:stylesheet>
