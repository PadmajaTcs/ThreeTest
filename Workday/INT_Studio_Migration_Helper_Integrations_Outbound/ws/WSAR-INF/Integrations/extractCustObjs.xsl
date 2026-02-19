<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="p.web.service.version"/>
    
    <xsl:accumulator name="custobj" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="wd:Custom_Object_Alias_Reference/wd:ID/text()" select="map:put($value, string(.), '')"/>
    </xsl:accumulator>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" on-no-match="shallow-copy" name="in-memory" exclude-result-prefixes="#all"/>
    
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}">
            <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Object_Data">
        
        <!--<xsl:copy-of select="copy-of()[map:contains(accumulator-after('custobj'),wd:Custom_Object_Alias)]"/>-->
        <xsl:apply-templates select="copy-of()[map:contains(accumulator-after('custobj'),wd:Custom_Object_Alias)]" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Instance_for_Test_Verification_Reference" priority="2" mode="in-memory"/>
    
    <xsl:template match="node()[wd:ID]" priority="1" mode="in-memory">
        <xsl:element name="{name()}">
            <!--   If there is more than one child wd:ID, copy them all except the WID
            If there is only one child of WID, copy it-->
            
            
            <xsl:choose>
                <xsl:when test="count(child::*[name()='wd:ID']) > 1">
                    <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
                </xsl:when>
                <xsl:when test="count(child::*[name()='wd:ID']) = 1">
                    <xsl:copy-of select="wd:ID"/>
                </xsl:when>
                
            </xsl:choose>
            
            <xsl:copy-of select="child::*[name()!='wd:ID']"/>
            
        </xsl:element>
    </xsl:template>
 
    
</xsl:stylesheet>