<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="env" version="2.0">
	
	<xsl:output method="xml" indent="yes" />
	
	
	<xsl:template match="/">
		<xsl:variable name="nonDistinctList">
			<wd:temp_root>
				<xsl:for-each select="//wd:Integration_Service_Data[exists(//wd:ID[@wd:type='Calculated_Field_ID'])]">
					
					<xsl:for-each select="//wd:Integration_Field_Override_Service_Data/wd:Integration_Document_Field_Override_Configuration_Data/wd:External_Field_Reference[exists(wd:ID[@wd:type = 'Calculated_Field_ID'])]">
						
						<wd:Calculated_Field_Reference_ID>
							<xsl:value-of select="wd:ID[@wd:type = 'Calculated_Field_ID']" />
							
						</wd:Calculated_Field_Reference_ID>
						
					</xsl:for-each>
				</xsl:for-each>
			</wd:temp_root>
		</xsl:variable>
		
		<!-- limit the CF responses -->
		<wd:temp_root>
			<xsl:for-each-group select="$nonDistinctList" group-by="wd:temp_root/wd:Calculated_Field_Reference_ID">
				
				<wd:Calculated_Field_Reference_ID>
					<xsl:value-of select="current-grouping-key()" />
				</wd:Calculated_Field_Reference_ID>
				
			</xsl:for-each-group>
		</wd:temp_root>
	</xsl:template>
</xsl:stylesheet>
