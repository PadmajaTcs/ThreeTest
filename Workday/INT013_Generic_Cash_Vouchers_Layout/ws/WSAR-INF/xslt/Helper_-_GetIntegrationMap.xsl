<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tdf="urn:com.workday/tdf" xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs" expand-text="yes" version="3.0">
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:output indent="no"/>
    
    <xsl:param name="inAllMaps"/>
    <xsl:param name="inIntgrationMapName"/>
    
    <xsl:template match="wd:Integration_System">
        <wd:Maps>
            <xsl:apply-templates/>
        </wd:Maps>
    </xsl:template>
    
    <xsl:template match="wd:Integration_Map_Data">

        <xsl:choose>
            <xsl:when test="$inAllMaps">
                <xsl:copy-of select="." />
            </xsl:when>
            <xsl:otherwise>
                <xsl:copy-of select=".[wd:Integration_Map_Name=$inIntgrationMapName]" />
            </xsl:otherwise>
        </xsl:choose>
        
    </xsl:template>
    
</xsl:stylesheet>
