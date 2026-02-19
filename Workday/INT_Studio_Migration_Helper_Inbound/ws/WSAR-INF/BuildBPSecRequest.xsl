<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="xs env "
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" exclude-result-prefixes="#all"/>
    
    
    <xsl:template match="/">
        <bsvc:Get_Business_Process_Security_Policies_Request xmlns:bsvc="urn:com.workday/bsvc">
            
            <bsvc:Request_References>
                
                <xsl:apply-templates/>
            </bsvc:Request_References>
            
        
            
            <bsvc:Response_Group>
                
                <bsvc:Include_Reference>1</bsvc:Include_Reference>
                
                <bsvc:Include_Business_Process_Security_Policy_Data>1</bsvc:Include_Business_Process_Security_Policy_Data>
            </bsvc:Response_Group>
        </bsvc:Get_Business_Process_Security_Policies_Request>
    </xsl:template>
    
    <xsl:template match="wd:Business_Process_Type_Reference">
       <wd:Business_Process_Type_Reference>
        <xsl:copy-of select="wd:ID[@wd:type='Business_Process_Type']"/>
        </wd:Business_Process_Type_Reference>
    </xsl:template>
</xsl:stylesheet>