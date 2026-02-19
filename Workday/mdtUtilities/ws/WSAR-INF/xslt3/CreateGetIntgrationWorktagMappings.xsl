<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
	xmlns:wd="urn:com.workday/bsvc"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<!--
		Omit the XML declaration so that an empty message is wholly empty and so that we can use non-emptyness as a
		means of determining that a webservice request should be made
		-->
	
	<xsl:output method="xml" omit-xml-declaration="true"/>

	<xsl:param name="effectiveDate" select="current-date()"/>
	<xsl:param name="entryDateTime" select="current-dateTime()"/>	

	<xsl:mode on-no-match="shallow-skip"/>

	<xsl:template match="/">
		<!--
			Find all of the configured integration worktag mapping IDs in the document
			-->
		<xsl:variable name="worktag_mappings" select="distinct-values(//wd:Integration_System_Data/wd:Integration_Attributes_Data/wd:Integration_Attribute_Data/wd:Integration_Attribute_Value_Data/wd:Instance_Reference/wd:ID[@wd:type='Integration_Worktag_Mapping_ID']/string(.))"/>

		<!--
			If we've got any worktag mappings then create the webservice request to retrieve those mappings
			-->
		
		<xsl:if test="exists($worktag_mappings)">
			<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc">
				<env:Header>
					<wd:Include_Reference_Descriptors_In_Response>1</wd:Include_Reference_Descriptors_In_Response>
				</env:Header>
				<env:Body>
					<wd:Get_Integration_Worktag_Mappings_Request wd:version="v33.0">
						<wd:Request_References>
							<xsl:for-each select="$worktag_mappings">
								<wd:Integration_Worktag_Mapping_Reference>
									<wd:ID wd:type="Integration_Worktag_Mapping_ID"><xsl:value-of select="."/></wd:ID>
								</wd:Integration_Worktag_Mapping_Reference>
							</xsl:for-each>
						</wd:Request_References>
						<wd:Response_Filter>
							<wd:As_Of_Effective_Date><xsl:value-of select="$effectiveDate"/></wd:As_Of_Effective_Date>
							<wd:As_Of_Entry_DateTime><xsl:value-of select="$entryDateTime"/></wd:As_Of_Entry_DateTime>
							<wd:Page>1</wd:Page>
							<wd:Count>100</wd:Count>
						</wd:Response_Filter>
					</wd:Get_Integration_Worktag_Mappings_Request>
				</env:Body>
			</env:Envelope>
		</xsl:if>
	</xsl:template>

</xsl:stylesheet>