<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:wd="urn:com.workday/bsvc" version="3.0">

    <xsl:param name="p.web.service.version"/>
    <xsl:param name="getAllIntSys" select="false()"/>

	<xsl:output method="xml" indent="yes" />

	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

	<xsl:template match="/">

				<wd:Get_Custom_Integration_Services_Request>
					<xsl:if test="xsd:boolean($getAllIntSys)=false()">
					<wd:Request_References>
						<xsl:apply-templates/>
				
					</wd:Request_References>
					</xsl:if>
				
				</wd:Get_Custom_Integration_Services_Request>
			
	</xsl:template>
	

	<xsl:template match="wd:ID[@wd:type='Integration_Service_Name']">
		<wd:Custom_Integration_Service_Reference>
			<xsl:copy-of select="."/>
		</wd:Custom_Integration_Service_Reference>
	</xsl:template>
</xsl:stylesheet>
