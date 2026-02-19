<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:key name="existing.isus" match="ISU" use="Name"></xsl:key>
    
    <xsl:template match="root">
         <xsl:apply-templates>
            <xsl:with-param name="existing" as="node()" select="snapshot(Existing)" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_User_DataXX">
           <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_User_Data">
        <xsl:param name="existing" as="node()" tunnel="yes"/>
        <!--<xsl:copy-of select="copy-of()[$existing[ISU=wd:User_Name]]"/>-->
        
        <XXX>
            <xsl:copy-of select="key('existing.isus',wd:User_Name,$existing)"></xsl:copy-of>
        </XXX>
        
       <!-- <xsl:if test="not(key('existing.isus',wd:User_Name,$existing))">
            <xsl:copy-of select="self::*[key('existing.isus',wd:User_Name,$existing)]"></xsl:copy-of>    
        </xsl:if>-->
        
    </xsl:template>
    
</xsl:stylesheet>