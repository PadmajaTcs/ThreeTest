<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:wd="urn:com.workday/bsvc"    
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="3.0"
    xmlns:j="http://www.w3.org/2005/xpath-functions">    
    <xsl:strip-space elements="*"/>
    <xsl:output method="text"/>
    <xsl:template match="AggLinesResp">
        {
        "requestLines": [
        <xsl:for-each select="root/data">
            {"id": "<xsl:value-of select="id"/>"}<xsl:if test="position()!=last()">,</xsl:if>
        </xsl:for-each>
        ]                             
        }
    </xsl:template>          
</xsl:stylesheet>