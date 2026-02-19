<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0" default-mode="streaming">
    
    <xsl:param name="rpt.owner" as="xs:string" select="''"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="streaming"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="wd:ID[@wd:type=('System_User_ID','WorkdayUserName')]">
        <wd:ID wd:type="System_User_ID">
        <xsl:choose>
            <xsl:when test="$rpt.owner=''">
                <xsl:value-of select="."/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$rpt.owner"/>
            </xsl:otherwise>
        </xsl:choose>
       
            
        </wd:ID> 
    </xsl:template>
    
    
</xsl:stylesheet>