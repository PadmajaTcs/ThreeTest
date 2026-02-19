<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs env" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>

    <xsl:template match="env:Envelope">
        <xsl:apply-templates select="*"/>
    </xsl:template>

    <xsl:template match="env:Body">
        <xsl:apply-templates select="*"/>
    </xsl:template>

    <xsl:template match="wd:Get_Workers_Response">
        <xsl:apply-templates select="wd:Response_Data"/>
    </xsl:template>

    <xsl:template match="wd:Worker">
        <wd:Worker>
            <xsl:apply-templates select="*"/>
        </wd:Worker>
    </xsl:template>
    
    <xsl:template match="wd:Worker_Reference"/>
    <xsl:template match="wd:ID [@wd:type = 'WID']"/>

</xsl:stylesheet>
