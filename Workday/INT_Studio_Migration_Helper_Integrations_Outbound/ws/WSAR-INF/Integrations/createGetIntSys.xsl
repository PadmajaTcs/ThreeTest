<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:wd="urn:com.workday/bsvc" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

	<xsl:template match="/">
		   <wd:Get_Integration_Systems_Request xmlns:wd="urn:com.workday/bsvc">
		<wd:Request_References>
		<xsl:apply-templates/>
		</wd:Request_References>
		</wd:Get_Integration_Systems_Request>
	</xsl:template>
	
	
	<xsl:template match="wd:Integration_System_Reference">
	<xsl:copy-of select="."/>
	</xsl:template>
	
</xsl:stylesheet>