<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	exclude-result-prefixes="#all" version="3.0">

	<xsl:param name="p.web.service.version" />
	<xsl:param name="all.leave.families" as="xs:boolean"/>
	
	<xsl:output method="xml" indent="yes" />
	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>
	
	

	<xsl:template match="/">
		
				<wd:Get_Leave_of_Absence_Rules_without_Dependencies_Request>
					<xsl:if test="$all.leave.families=false()">
					<wd:Request_References>
						<xsl:apply-templates/>
						
						
					</wd:Request_References>
					</xsl:if>
				</wd:Get_Leave_of_Absence_Rules_without_Dependencies_Request>
	</xsl:template>
	
	<!--<xsl:for-each
		select="env:Envelope/env:Body/wd:Get_Leave_Families_Response/wd:Response_Data/wd:Leave_Family/wd:Leave_Family_Data/wd:Leave_Type_Data/wd:Leave_of_Absence_Eligibility_Rule_References">
		<bsvc:Leave_of_Absence_Rule_Reference>
			<!-\-Zero or more repetitions: -\->
			<bsvc:ID bsvc:type="Leave_of_Absence_Rule_ID">
				<xsl:value-of select="wd:Leave_of_Absence_Rule_Reference_ID" />
			</bsvc:ID>
		</bsvc:Leave_of_Absence_Rule_Reference>
	</xsl:for-each>-->
	
	<!--<xsl:for-each
		select="env:Envelope/env:Body/wd:Get_Leave_Families_Response/wd:Response_Data/wd:Leave_Family/wd:Leave_Family_Data/wd:Leave_Type_Data/wd:Validation_Reference/wd:Leave_of_Absence_Validation_Rule_Reference">
		<bsvc:Leave_of_Absence_Rule_Reference>
			<!-\-Zero or more repetitions: -\->
			<bsvc:ID bsvc:type="Leave_of_Absence_Rule_ID">
				<xsl:value-of select="wd:Leave_of_Absence_Rule_Reference_ID" />
			</bsvc:ID>
		</bsvc:Leave_of_Absence_Rule_Reference>
	</xsl:for-each>-->
	
	<xsl:template match="wd:Leave_of_Absence_Rule_Reference_ID">
		<wd:Leave_of_Absence_Rule_Reference>
			<wd:ID wd:type="Leave_of_Absence_Rule_ID">
				<xsl:value-of select="." />
			</wd:ID>
		</wd:Leave_of_Absence_Rule_Reference>
	</xsl:template>
	
	
</xsl:stylesheet>
