<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs map"
    version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:param name="p.web.service.version"/>
    <xsl:param name="security.prefix" select="current-dateTime()"/>
    
    <xsl:accumulator name="sec.groups" as="map(xs:string,xs:string)" initial-value="map{}"
        streamable="yes">
        <xsl:accumulator-rule match="wd:Integration_System_Security_Group__Unconstrained__Data"
            select="map:put($value, string(@wd:ID), '')"/>
    </xsl:accumulator>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/">
     <wd:root wd:version="{$p.web.service.version}">
        <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
    
   
    
    <xsl:template match="wd:Segment-Based_Security_Group">
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Segment-Based_Security_Group" mode="in-memory">
        <xsl:variable name="cp" select="copy-of()"/>
        <xsl:for-each select="wd:Segment-Based_Security_Group_Data/wd:Security_Group_Reference">
            <xsl:variable name="ref" select="wd:ID[@wd:type='Tenant_Security_Group_ID']"/>
            <xsl:if test="$ref">
                <xsl:if test="map:contains(accumulator-after('sec.groups'),$ref)">
                    <xsl:copy-of select="$cp"></xsl:copy-of> 
                </xsl:if>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>
    
  
</xsl:stylesheet>