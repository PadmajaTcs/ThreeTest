<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:wd="urn:com.workday/bsvc"
	exclude-result-prefixes="xs"
	version="3.0">
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>
	<xsl:output indent="yes"/>
	
	<xsl:template match="/">
		<root>
				<xsl:apply-templates/>
		</root>
	</xsl:template>
	
	<xsl:template match="wd:Integration_System_Security_Group__Unconstrained__Data">
		<wd:Get_Domain_Security_Policy_Request>
			<wd:Request_Criteria>
		<wd:Security_Group_Reference>
			<wd:ID wd:type='Tenant_Security_Group_ID'><xsl:value-of select="@wd:ID"/></wd:ID>
		</wd:Security_Group_Reference>
			</wd:Request_Criteria>
		</wd:Get_Domain_Security_Policy_Request>
	</xsl:template>
	
	<xsl:template match="wd:ID[@wd:type='Tenant_Security_Group_ID'] ">
		<wd:Get_Domain_Security_Policy_Request>
			<wd:Request_Criteria>
		<wd:Security_Group_Reference>
			<wd:ID wd:type='Tenant_Security_Group_ID'><xsl:value-of select="."/></wd:ID>
		</wd:Security_Group_Reference>
			</wd:Request_Criteria>
		</wd:Get_Domain_Security_Policy_Request>
	</xsl:template>
</xsl:stylesheet>