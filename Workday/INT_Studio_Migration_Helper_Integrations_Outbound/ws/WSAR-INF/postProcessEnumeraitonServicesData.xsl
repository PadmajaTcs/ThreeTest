<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="2.0">

    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="/">
        <wd:root>
            <xsl:for-each select="env:Envelope/env:Body/wd:Get_Integration_Enumeration_Definitions_Response/wd:Response_Data/wd:Integration_Enumeration_Definition/wd:Integration_Enumeration_Definition_Data">
                <xsl:element name="{concat('wd:',local-name())}">
                    <xsl:for-each select="child::node()[local-name() != '']">
                        <xsl:choose>
                            <xsl:when test="local-name() = 'Valid_Value'">
                                <xsl:element name="{concat('wd:',local-name())}">
                                    <xsl:copy-of select="wd:Valid_Value_Data"/>
                                </xsl:element>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:element name="{concat('wd:',local-name())}">
                                    <xsl:value-of select="."/>
                                </xsl:element>
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                </xsl:element>
            </xsl:for-each>
        </wd:root>
    </xsl:template>
</xsl:stylesheet>
