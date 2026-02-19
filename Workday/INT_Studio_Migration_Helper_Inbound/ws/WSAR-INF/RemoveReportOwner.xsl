<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="wd:Tenanted_Report_Definition_System_User_Reference/wd:ID">
        <wd:ID>
            <xsl:copy-of select="@*"/>
            <xsl:text>wd-support</xsl:text>
        </wd:ID>
    </xsl:template>
    
</xsl:stylesheet>