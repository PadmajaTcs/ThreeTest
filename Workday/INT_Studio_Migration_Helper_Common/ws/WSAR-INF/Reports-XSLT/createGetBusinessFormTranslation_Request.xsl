<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc">
	
	<xsl:param name="p.web.service.version"/>


<xsl:output indent="yes"/>

	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

	<xsl:template match="/">
	
			
						<wd:Get_Custom_Business_Form_Report_Design_Translation_Attachments_Request wd:version="{$p.web.service.version}">
						
							<wd:Request_References>
								<xsl:apply-templates/>
							
							</wd:Request_References>
							
						
						</wd:Get_Custom_Business_Form_Report_Design_Translation_Attachments_Request>
		
	</xsl:template>
	

	<xsl:template match="wd:Custom_Business_Form_Report_Design_Translation_Attachment_Reference">
		<wd:Custom_Business_Form_Report_Design_Translation_Attachment_Reference>
			<xsl:copy-of select="wd:ID[@wd:type = 'File_ID']" />
		</wd:Custom_Business_Form_Report_Design_Translation_Attachment_Reference>
	</xsl:template>
</xsl:stylesheet>