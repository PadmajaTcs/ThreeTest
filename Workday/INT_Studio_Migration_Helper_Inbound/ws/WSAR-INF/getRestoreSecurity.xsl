<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc">

<xsl:mode streamable="yes" on-no-match="shallow-skip"/>


	<xsl:template match="/">
		<wd:root wd:version="v34.1">
			<xsl:apply-templates/>
		</wd:root>
	</xsl:template>
	
	<xsl:template match="wd:Domain_Security_Policy_Data | wd:Business_Process_Security_Policy_Data">
		<xsl:copy-of select="."/>
	</xsl:template>
	
</xsl:stylesheet>