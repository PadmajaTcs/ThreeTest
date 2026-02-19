<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
  
  <xsl:param name="p.web.service.version"/>
  
    <xsl:mode streamable="yes" on-no-match="shallow-skip" exclude-result-prefixes="#all"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy" exclude-result-prefixes="#all"/>
    <xsl:mode streamable="no" on-no-match="shallow-copy" name="in-memory" exclude-result-prefixes="#all"/>
    
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
        <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
    
   <xsl:output indent="yes"></xsl:output>
  
    <xsl:template match="wd:Document_Builder_Data">
     
             <xsl:apply-templates select="copy-of()" mode="in-memory"/>
       
    </xsl:template>
  
       
    <xsl:template match="wd:Integration_Attribute_Value_Data" mode="in-memory">
        
        <!--If attribute is API version, an error is thrown if both the text value and the instance reference are present-->
        <wd:Integration_Attribute_Value_Data>
            <xsl:choose>
                <xsl:when test="wd:Instance_Reference[wd:ID[@wd:type='Version']]">
                    <xsl:copy-of select="wd:Text"/>
                </xsl:when>
                <xsl:otherwise>
                    <!--<xsl:copy-of select="child::*"/>-->
                    <xsl:apply-templates mode="in-memory"/>
                </xsl:otherwise>
            </xsl:choose>
        </wd:Integration_Attribute_Value_Data>
    </xsl:template>
    
    
  
    
    <xsl:template match="node()[wd:ID]" mode="in-memory">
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
            
            
            <xsl:apply-templates/>
            
        </xsl:element>
    </xsl:template>
    
 
</xsl:stylesheet>