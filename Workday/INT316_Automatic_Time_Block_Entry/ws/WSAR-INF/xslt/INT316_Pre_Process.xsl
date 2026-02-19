<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" xmlns:xsd="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="wd xs xsl xsd" version="3.0">
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:template match="wd:Report_Data">
        <xsl:copy>
            <xsl:for-each select="wd:Report_Entry">
                <wd:Reported_Date><xsl:value-of select="wd:Reported_Date" /></wd:Reported_Date>
            </xsl:for-each>
        </xsl:copy>
    </xsl:template>
    
 
</xsl:stylesheet>