<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc">

	<xsl:param name="p.web.service.version"/>
	
	
	 <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
	 
	<xsl:template match="/">
	
				<wd:Get_Custom_Business_Form_Layouts_Request>
				
					<wd:Request_References>
					<xsl:apply-templates/>
						
					</wd:Request_References>
					
				</wd:Get_Custom_Business_Form_Layouts_Request>
	
	</xsl:template>
	
	<xsl:template match="wd:ID[@wd:type='Custom_Business_Form_Layout_ID']">
	<wd:Custom_Business_Form_Layout_Reference>
								<wd:ID wd:type="Custom_Business_Form_Layout_ID">
									<xsl:value-of select="." />
								</wd:ID>
							</wd:Custom_Business_Form_Layout_Reference>
	</xsl:template>
</xsl:stylesheet>