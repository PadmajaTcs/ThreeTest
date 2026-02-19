<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xsd env"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>    
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="replicate"/>    

    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:param name="inMapName" as="xsd:string"/>
    
    <xsl:template match="/env:Envelope/env:Body/wd:Get_Integration_Systems_Response/wd:Response_Data/wd:Integration_System/wd:Integration_System_Data/wd:Integration_Maps_Data">
        <xsl:apply-templates select="wd:Integration_Map_Data/copy-of()[wd:Integration_Map_Name = $inMapName]" mode="replicate"/>
    </xsl:template>
    
    <xsl:template match="wd:Integration_Map_Data" mode="replicate">
        <xsl:copy>
            <xsl:apply-templates select="wd:Integration_Map_Value_Data" mode="replicate"/>
        </xsl:copy>
    </xsl:template>
</xsl:stylesheet>
