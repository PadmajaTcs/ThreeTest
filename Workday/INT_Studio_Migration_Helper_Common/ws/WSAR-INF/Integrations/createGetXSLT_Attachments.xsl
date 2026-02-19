<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:wd="urn:com.workday/bsvc"
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
	exclude-result-prefixes="xs env"
	version="3.0">
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>
	
	<xsl:template match="/">
		<wd:Get_XSLT_Attachment_Transformations_Request>
			<wd:Request_References>
				<xsl:apply-templates/>
			</wd:Request_References>
		</wd:Get_XSLT_Attachment_Transformations_Request>
	</xsl:template>
	
	<xsl:template match="wd:XSLT_Attachment_Transformation_Reference">
		<wd:XSLT_Attachment_Transformation_Reference>
			<xsl:copy-of select="wd:ID[@wd:type='File_ID']"/>
		</wd:XSLT_Attachment_Transformation_Reference>
	</xsl:template>
</xsl:stylesheet>