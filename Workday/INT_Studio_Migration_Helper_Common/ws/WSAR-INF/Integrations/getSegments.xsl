<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs map"
    version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:param name="p.web.service.version"/>
    
    <xsl:accumulator name="segments" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="wd:Segment-Based_Security_Group_Data/wd:Security_Segment_Reference/wd:ID[@wd:type='Integration_System_Security_Segment_ID']/text()"
            select="map:put($value, string(.), '')"/>
    </xsl:accumulator>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy"/>
    
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
            <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
    
  
    
    <xsl:template match="wd:Integration_System_Security_Segment_Data">
         <!--<xsl:copy-of select="copy-of()[map:contains(accumulator-after('segments'),wd:ID)]"/>-->
        <xsl:apply-templates select="copy-of()[map:contains(accumulator-after('segments'),wd:ID)]" mode="copy"/>
    </xsl:template>
    
    <xsl:template match="wd:Specific_Integration_System_Reference" mode="copy">
        <wd:Specific_Integration_System_Reference>
            <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
        </wd:Specific_Integration_System_Reference>
    </xsl:template>
  
</xsl:stylesheet>