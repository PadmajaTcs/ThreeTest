<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:wd="urn:com.workday/bsvc">
    
    <xsl:param name="wrapperEltName"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
	<xsl:template match="wd:Launch_Integration_Event_Data | /wd:Integration_Event">
	    <xsl:element name="mdti:{$wrapperEltName}" namespace="urn:com.workday/multiDocumentTransform/Input">
    			<xsl:copy-of select="*"/>
    		</xsl:element>
	</xsl:template>
</xsl:stylesheet>