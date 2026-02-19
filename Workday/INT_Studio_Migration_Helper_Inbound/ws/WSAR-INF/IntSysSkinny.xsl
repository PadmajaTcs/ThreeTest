<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:mode streamable="no" name="in-memory" on-no-match="deep-skip"/>
    
    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>
    
    
    <xsl:template match="wd:Integration_System_Data">
        <wd:Integration_System_Data>
            <xsl:apply-templates select="copy-of()" mode="in-memory"/>
        </wd:Integration_System_Data>
    </xsl:template>
    
    
    <xsl:template match="wd:Integration_System_Data" mode="in-memory">
     
      <xsl:apply-templates mode="in-memory"/>
   
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_ID" mode="in-memory">
        <xsl:element name="{name()}">
            <xsl:copy-of select="@*"/>
            <!--Replace spaces with underscores-->
            <xsl:variable name="no.space" select="replace(.,' ','_')"/>
            <!--Remove any non alpha numeric characters (excluding underscores and / and hyphens)-->
            <xsl:value-of select="replace($no.space,'[^a-zA-Z0-9_/-]','')"/>
        </xsl:element>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Name | wd:Integration_Template_Reference" mode="in-memory">
        <xsl:copy-of select="."/>
    </xsl:template>
    
</xsl:stylesheet>