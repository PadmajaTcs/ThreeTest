<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
	xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">

	<xsl:param name="p.web.service.version" />
	<xsl:param name="p.web.service.version.gte.26" select="true()"/>
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

	<xsl:output method="xml" indent="yes" />

	<xsl:template match="/">
		<wd:Get_Tenanted_Report_Definitions_Request xmlns:wd="urn:com.workday/bsvc" wd:version="{$p.web.service.version}">
			<wd:Request_References>
				<xsl:apply-templates/>
			</wd:Request_References>
		</wd:Get_Tenanted_Report_Definitions_Request>
	</xsl:template>
	
	
	
	<xsl:template match="wd:Custom_Report_Definition_Reference | wd:Tenanted_Report_Definition_Reference | wd:Population_Custom_Report_Reference">
		<wd:Tenanted_Report_Definition_Reference>
			<xsl:copy-of select="wd:ID"/>
		</wd:Tenanted_Report_Definition_Reference>
	</xsl:template>
	
	<xsl:template match="wd:ID[@wd:type='Custom_Report_ID']">
	<wd:Tenanted_Report_Definition_Reference>
			<xsl:copy-of select="."/>
		</wd:Tenanted_Report_Definition_Reference>
	</xsl:template>
	
	
	
</xsl:stylesheet>
