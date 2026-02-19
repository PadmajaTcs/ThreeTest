<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="getAllIntSys" as="xs:boolean" select="false()"/>
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="doc.build" streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
        <wd:Get_Document_Builders_Request>
        <xsl:if test="$getAllIntSys=false()">
        <wd:Request_References>
            <xsl:apply-templates/>
            </wd:Request_References>
            </xsl:if>
        </wd:Get_Document_Builders_Request>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Integration_Service_Data">
        <xsl:apply-templates select="copy-of()[wd:Custom_Data_Initialization_Service_Data]" mode="doc.build"/>
    </xsl:template>
    
    <xsl:template match="wd:Document_Builder_Data">
        <xsl:apply-templates mode="doc.build"/>
    </xsl:template>
    
    <xsl:template match="wd:Document_Builder_Reference" mode="doc.build">
        <wd:Document_Builder_Reference>
            <wd:ID wd:type="Document_Builder_Name"><xsl:value-of select="wd:ID[@wd:type='Document_Builder_Name']"/></wd:ID>
        </wd:Document_Builder_Reference>
    </xsl:template>
    
</xsl:stylesheet>