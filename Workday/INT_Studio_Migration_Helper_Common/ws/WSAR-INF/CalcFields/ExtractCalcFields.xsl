<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="xs"
    version="3.0">
  
   <xsl:param name="p.web.service.version"/>
   
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy" exclude-result-prefixes="#all"/>
    <xsl:mode streamable="no" on-no-match="shallow-copy" name="in-memory" exclude-result-prefixes="#all"/>
 
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}">
        <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
  
    <xsl:template match="wd:Calculated_Field_Data">
        <!--<xsl:copy-of select="."/>-->
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Prompt_Calculated_Field_Parameter" priority="2" mode="in-memory">
        <wd:Prompt_Calculated_Field_Parameter>
            <xsl:copy-of select="wd:ID"/>
        </wd:Prompt_Calculated_Field_Parameter>
    </xsl:template>
    
    <xsl:template match="node()[wd:ID]" priority="1" mode="in-memory">
        <xsl:element name="{name()}">
         <!--   <xsl:choose>
                <xsl:when test="wd:ID[@wd:type!='WID']">
                    <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:copy-of select="wd:ID[@wd:type='WID']"/>
                </xsl:otherwise>
            </xsl:choose>-->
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