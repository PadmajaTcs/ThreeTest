<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:meta="metadata"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:this="urn:this"
    exclude-result-prefixes="xs this tv is wd meta" version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="no" on-no-match="shallow-copy"/>
        
    <xsl:template match="wd:Effective_Date">
        <wd:NumberEffDate>
            <xsl:value-of select="translate(., '-', '')"/>
        </wd:NumberEffDate>
        <wd:Effective_Date>
            <xsl:value-of select="."/>
        </wd:Effective_Date>
    </xsl:template>
    
</xsl:stylesheet>
