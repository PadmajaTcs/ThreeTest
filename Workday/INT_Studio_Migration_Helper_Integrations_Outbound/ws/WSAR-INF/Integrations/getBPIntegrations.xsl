<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
    
   
        <wd:Get_Integration_Systems_Request>
            <wd:Request_Criteria>
                   <xsl:apply-templates/>
            </wd:Request_Criteria>
         
        </wd:Get_Integration_Systems_Request>
        
    
        
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Integration_System_ID']">
        <wd:Integration_System_Reference >
            <xsl:copy-of select="."/>
        </wd:Integration_System_Reference>
    </xsl:template>
    
</xsl:stylesheet>