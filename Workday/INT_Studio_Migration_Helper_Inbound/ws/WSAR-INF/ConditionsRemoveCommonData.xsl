<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="wd:root">
        <wd:root>
            <xsl:copy-of select="@*"/>
            <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
    
    <xsl:template match="wd:Condition_Rule_Common_Data">
        <wd:Condition_Rule_Data>
            <xsl:copy-of select="child::*"/>
        </wd:Condition_Rule_Data>
    </xsl:template>
</xsl:stylesheet>