<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:wd="urn:com.workday/bsvc"
	exclude-result-prefixes="xs"
	version="3.0">
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>
	
	<xsl:template match="/">
		<wd:Get_Integration_System_Security_Segments_Request>
			<wd:Request_References>
				<xsl:apply-templates/>
			</wd:Request_References>
		</wd:Get_Integration_System_Security_Segments_Request>
	</xsl:template>
	
	<xsl:template match="wd:ID[@wd:type='Integration_System_Security_Segment_ID']">
		<wd:Integration_System_Security_Segment_Reference>
			<wd:ID wd:type="Integration_System_Security_Segment_ID"><xsl:value-of select="."/></wd:ID>
		</wd:Integration_System_Security_Segment_Reference>
	</xsl:template>
</xsl:stylesheet>