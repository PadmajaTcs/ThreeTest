<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    
    <xsl:template match="/">
        <ISUs>
            <xsl:apply-templates/>
        </ISUs>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_User_Data">
        <xsl:apply-templates select="copy-of()[wd:User_Name]" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_User_Data" mode="in-memory">
        <ISU>
             
            <INTSYS_ID><xsl:value-of select="wd:Integration_System_Reference/wd:ID[@wd:type='Integration_System_ID']"/></INTSYS_ID>
            <INTSYS_NAME><xsl:value-of select="wd:Integration_System_Reference/@wd:Descriptor"/></INTSYS_NAME>
            <ISU_NAME><xsl:value-of select="wd:User_Name"/></ISU_NAME>
        </ISU>
    </xsl:template>
    
</xsl:stylesheet>