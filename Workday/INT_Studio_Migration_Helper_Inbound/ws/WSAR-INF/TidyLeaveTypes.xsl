<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    
    <xsl:template match="wd:Enabled_for_Worker_Type_Reference">
        <wd:Enabled_for__Worker__Type_Reference>
            <xsl:copy-of select="child::*"/>
        </wd:Enabled_for__Worker__Type_Reference>
    </xsl:template>
</xsl:stylesheet>