<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tdf="urn:com.workday/tdf" xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs" expand-text="yes" version="3.0">
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:output indent="yes"/>
    
    <xsl:param name="inAllAttributes"/>
    <xsl:param name="inIntgrationServiceAttributeName"/>
    
    <xsl:template match="wd:Integration_System">
        <wd:Attributes>
            <xsl:apply-templates/>
        </wd:Attributes>
    </xsl:template>
    
    <xsl:template match="wd:Integration_Attribute_Data">
        <xsl:choose>
            <xsl:when test="$inAllAttributes">
                <xsl:copy-of select="./wd:Integration_Attribute_Value_Data" />
            </xsl:when>
            <xsl:otherwise>
                <xsl:copy-of select=".[wd:Integration_Attribute_Reference/wd:ID[@wd:parent_type eq 'Integration_Service_Name']/@wd:parent_id=$inIntgrationServiceAttributeName]" />
            </xsl:otherwise>
        </xsl:choose>
        
    </xsl:template>
    
</xsl:stylesheet>
