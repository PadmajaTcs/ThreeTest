<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/">
       <wd:Get_Business_Process_Security_Policies_Request>
        <wd:Request_References>
            <xsl:apply-templates/>
       </wd:Request_References>
       </wd:Get_Business_Process_Security_Policies_Request>
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Business_Process_Type']">
    <wd:Business_Process_Type_Reference>
        <xsl:copy-of select="."/>
        </wd:Business_Process_Type_Reference>
    </xsl:template>
    
  
    
</xsl:stylesheet>