<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="3.0">
    
    <!--
        Extract just the Integration_System definition removing any integration service attachments which might otherwise occupy considerable storage
        -->
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="yes" name="copy" on-no-match="shallow-copy"/>
    
    <xsl:output method="xml" indent="no"/>
    <xsl:strip-space elements="*"/>
    
    <xsl:template match="/">
    		<mdti:IntegrationSystems xmlns:mdti="urn:com.workday/multiDocumentTransform/Input">
    			<xsl:apply-templates/>
    		</mdti:IntegrationSystems>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System">
    		<xsl:apply-templates select="." mode="copy"/>
    </xsl:template>
    
    <!--
    		Eliminate any attachment data
     -->
    <xsl:template match="wd:Integration_Attachment_Service_Data" mode="copy"/>
    
</xsl:stylesheet>