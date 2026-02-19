<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="getAllIntSys"/>
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
        
        
        <ISUs>
             <xsl:apply-templates/>                
        </ISUs>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_ID">
        <IntSys><xsl:value-of select="."/></IntSys>
    </xsl:template>
    
    
   <xsl:template match="wd:User_Name">
       <ISU><xsl:value-of select="."/></ISU>
    </xsl:template>
</xsl:stylesheet>