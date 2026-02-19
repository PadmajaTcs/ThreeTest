<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">
	
	<xsl:param name="p.web.service.version"/>  
	
	<xsl:output method="xml" indent="yes" />
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>
	
	<xsl:template match="/">
		
		<env:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:bsvc="urn:com.workday/bsvc">
			<env:Header />
			<env:Body>
				<wd:Get_Calculated_Fields_Request wd:version="{$p.web.service.version}">
					<wd:Request_References>
						<xsl:apply-templates/>
						<!-- <xsl:for-each-group select="$data/reports" group-by="$data/reports/wid">
                            <wd:Tenanted_Report_Definition_Base_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="current-grouping-key()" />
                                </wd:ID>
                            </wd:Tenanted_Report_Definition_Base_Reference>
                        </xsl:for-each-group>-->
					</wd:Request_References>
					<wd:Response_Filter>
						<wd:Page>1</wd:Page>
						<wd:Count>999</wd:Count>
					</wd:Response_Filter>
				</wd:Get_Calculated_Fields_Request>
			</env:Body>
		</env:Envelope>
		
	</xsl:template>
	
	<xsl:template match="wd:ID[@wd:type='Calculated_Field_ID']">
		<wd:Calculated_Field_Reference>
			<wd:ID wd:type="Calculated_Field_ID"><xsl:value-of select="."/></wd:ID>
		</wd:Calculated_Field_Reference>
		
		
	</xsl:template>
</xsl:stylesheet>
