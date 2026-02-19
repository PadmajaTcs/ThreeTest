<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="http://this.com"
    exclude-result-prefixes="xs math this"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <xsl:template match="wd:Report_Data">
        <root>
            <xsl:for-each select="wd:Report_Entry/copy-of()">
                <Journal_WID><xsl:value-of select="wd:Journal/wd:ID[@wd:type='WID']"/></Journal_WID>
            </xsl:for-each>
        </root>
    </xsl:template>
</xsl:stylesheet>
