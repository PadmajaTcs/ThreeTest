<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="xs env"
    version="3.0">
    
 
    <xsl:param name="p.web.service.version"/>
    <xsl:param name="security.prefix"/>
    
    <xsl:output indent="yes"/>
    
    <xsl:accumulator name="isus" as="map(xs:string,xs:string)" initial-value="map{}"
        streamable="yes">
        <xsl:accumulator-rule match="wd:Request_Criteria/wd:Integration_System_User_Reference/wd:ID[@wd:type='WorkdayUserName']/text()"
            select="map:put($value, string(.), '')"/>
    </xsl:accumulator>
    
   
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy" exclude-result-prefixes="env" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/"> 
        <wd:root wd:version="{$p.web.service.version}">
             <xsl:apply-templates/>
         </wd:root>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Security_Group__Unconstrained__Data">
        <wd:Integration_System_Security_Group__Unconstrained__Data>
            <xsl:attribute name="wd:ID" select="@wd:ID"/>
            <xsl:apply-templates mode="copy"/>
        </wd:Integration_System_Security_Group__Unconstrained__Data>
       
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_User_Reference" mode="copy">
        <xsl:for-each select="copy-of()[map:contains(accumulator-after('isus'),wd:ID[@wd:type='WorkdayUserName'])]">
            <wd:Integration_System_User_Reference>
                <xsl:for-each select="wd:ID[@wd:type!='WID']">
                    <wd:ID>
                        <xsl:attribute name="wd:type" select="@wd:type"/>
                        <xsl:value-of select="."/>
                    </wd:ID>
                </xsl:for-each>
            </wd:Integration_System_User_Reference>
        </xsl:for-each>
    </xsl:template>
    
   
</xsl:stylesheet>