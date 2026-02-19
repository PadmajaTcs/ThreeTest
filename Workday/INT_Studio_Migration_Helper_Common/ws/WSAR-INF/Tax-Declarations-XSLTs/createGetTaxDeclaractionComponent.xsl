<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc"
	exclude-result-prefixes="#all" version="3.0">

	<xsl:param name="p.web.service.version" />

	<xsl:output method="xml" indent="no" />

<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

	<xsl:template match="/root">
	<!-- 
	  <env:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:bsvc="urn:com.workday/bsvc">
            <env:Header/>
            <env:Body>
		
		<wd:Get_Tax_Declaration_Text_Components_Request>
			
			<wd:Request_References>
				
				<xsl:apply-templates/>	
			</wd:Request_References>
		</wd:Get_Tax_Declaration_Text_Components_Request>
		 </env:Body>
        </env:Envelope>
        -->
        <root>
		<xsl:for-each
			select="wd:Tax_Declaration_Definition_Data/wd:Tax_Declaration_Definition_Line_Data/wd:Tax_Declaration_Component_Reference">
			<Tax_Declaration_Component_Reference>
				<ID>
					<xsl:value-of select="wd:ID[@wd:type='WID']" />
				</ID>
			</Tax_Declaration_Component_Reference>
		</xsl:for-each>
	</root>
	</xsl:template>
	
	
	<xsl:template match="wd:Tax_Declaration_Component_ReferenceXX">
		<wd:Tax_Declaration_Text_Component_Reference>
			<!--Zero or more repetitions:-->
			<wd:ID wd:type="WID"><xsl:value-of select="wd:ID[@wd:type='WID']" /></wd:ID>
		</wd:Tax_Declaration_Text_Component_Reference>
	</xsl:template>
	
	<!--
	<root>
		<xsl:for-each
			select="env:Envelope/env:Body/wd:Get_Tax_Declaration_Definitions_Response/wd:Response_Data/wd:Tax_Declaration_Definition/wd:Tax_Declaration_Definition_Data/wd:Tax_Declaration_Definition_Line_Data/wd:Tax_Declaration_Component_Reference">
			<Tax_Declaration_Component_Reference>
				<ID>
					<xsl:value-of select="wd:ID[@wd:type='WID']" />
				</ID>
			</Tax_Declaration_Component_Reference>
		</xsl:for-each>
	</root>
	-->
	
</xsl:stylesheet>
