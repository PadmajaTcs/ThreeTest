<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:mdti="urn:com.workday/multiDocumentTransform/Input"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="3.0">
    
    <xsl:param name="mdti_filename"/>
    <xsl:param name="mdti_contentType"/>
    
    <!--
        Extract just the Integration_System definition removing any integration service attachments which might otherwise occupy considerable storage
        -->
    
    <xsl:mode streamable="yes" on-no-match="deep-copy"/>
    <xsl:output method="xml" indent="no"/>
    <xsl:strip-space elements="*"/>
    
    <xsl:template match="/">
    		<mdti:File mdti:filename="{$mdti_filename}" mdti:contentType="{$mdti_contentType}">
    			<xsl:copy-of select="*"/>
    		</mdti:File>
    </xsl:template>
    
</xsl:stylesheet>