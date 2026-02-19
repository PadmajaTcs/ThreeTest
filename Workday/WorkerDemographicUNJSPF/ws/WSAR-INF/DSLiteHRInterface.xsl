<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this"
    xmlns:ds1="DutyStations"
    exclude-result-prefixes="xs this wd" version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:template match="wd:Integration_Worktag_Mapping_Data">
        <ds1:DutyStations>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
        </ds1:DutyStations>
    </xsl:template>
    
    <xsl:template match="wd:Mapping_Detail" mode="in-memory">
        <ds1:DutyStation>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
        </ds1:DutyStation> 
    </xsl:template>
    
    
    <!-- 
        This variable contains a mapping from input element name to output element name.  We can use this
        to provide common template handling of reference or value types without needing to produce a
        separate template for each.  Note that only element names that are different are necessary here.
    -->
    
    <xsl:variable name="ReplacementGroupElementMap" as="map(xs:string,xs:string)" select="
        map {
        'External_Code': 'Code',
        'Worktag_Reference': 'RefID'
        }"/>
    
    <!-- Uses value -->
    <xsl:template match="wd:External_Code" mode="in-memory">
        
        <xsl:element name="ds1:{this:getElementName(local-name())}">
            <xsl:value-of select="."/>
        </xsl:element>
        
    </xsl:template>
    
    <!-- Date Formatting -->
    <xsl:template match="wd:Worktag_Reference" mode="in-memory">
        
        <xsl:element name="ds1:{this:getElementName(local-name())}">
            <xsl:value-of select="wd:ID[@wd:type='Organization_Reference_ID']"/>
        </xsl:element>
        
    </xsl:template>
    
    <!-- 
        Checks to see if map returns anything. If not uses local-name 
    -->
    <xsl:function name="this:getElementName" as="xs:string">
        <xsl:param name="ElementName" as="xs:string"/>
        <xsl:choose>
            <xsl:when test="$ReplacementGroupElementMap($ElementName)">
                <xsl:sequence select="$ReplacementGroupElementMap($ElementName)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:sequence select="$ElementName"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>
    
</xsl:stylesheet>
