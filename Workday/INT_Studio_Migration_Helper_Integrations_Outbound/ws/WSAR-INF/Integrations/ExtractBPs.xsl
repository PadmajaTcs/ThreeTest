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
  
    <xsl:template match="wd:Business_Process_Definition_Data">
     
             <xsl:apply-templates select="copy-of()" mode="in-memory"/>
       
    </xsl:template>
  
    
    <xsl:template match="wd:Valid_Value" mode="in-memory">
        <wd:Valid_Value>
            <xsl:copy-of select="wd:Valid_Value_Data"/>
        </wd:Valid_Value>
    </xsl:template>
    
   
    
    <xsl:template match="wd:Security_Group_Reference | wd:Security_Segment_Reference" mode="copy">
        <xsl:element name="{name()}">
            <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
        </xsl:element>
    </xsl:template>
    
      
   
    
    <xsl:template match="wd:Integration_System_ID" mode="in-memory">
     <!--   <xsl:if test="contains(.,' ')">
            <xsl:message select="concat('Integration system ref ID cannot contain spaces. The integration has not been included in the file. Either amend the reference ID or exclude the integration.',.)"></xsl:message>
            
        </xsl:if>
        -->
        <xsl:copy-of select="."/>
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
            
        </xsl:element>
    </xsl:template>
    
   <!-- <xsl:template match="wd:Integration_Map_Name | wd:Integration_Map_Default_Parameter_Initialization_Data" mode="copy">

        <xsl:message>
            <xsl:text>This element is not supported by the API
            </xsl:text>
            
            <xsl:copy-of select="."/>
        </xsl:message>
    </xsl:template>-->
    
</xsl:stylesheet>