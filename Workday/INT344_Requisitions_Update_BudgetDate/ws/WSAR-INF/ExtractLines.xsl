<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc">

    <xsl:template match="/">
        <root>
            <xsl:apply-templates select="//wd:Service_Request_Line_Data"/>
            <xsl:apply-templates select="//wd:Item_Request_Line_Data"/>
        </root>
    </xsl:template>

    <xsl:template match="wd:Service_Request_Line_Data">
        <row>
            <xsl:copy-of select="."/>
        </row>
    </xsl:template>

    <xsl:template match="wd:Item_Request_Line_Data">
        <row>
            <xsl:copy-of select="."/>
        </row>
    </xsl:template>

</xsl:stylesheet>