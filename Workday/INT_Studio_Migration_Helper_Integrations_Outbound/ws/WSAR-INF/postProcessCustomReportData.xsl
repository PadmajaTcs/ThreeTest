<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="2.0">
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.convert.list"/>
    
    <xsl:template match="/">
        <env:Envelope>
            <env:Body>
                <wd:Get_Tenanted_Report_Definitions_Response>
                    <wd:Response_Data>
                        <xsl:for-each select="env:Envelope/env:Body/wd:Get_Tenanted_Report_Definitions_Response/wd:Response_Data/wd:Tenanted_Report_Definition">
                            <xsl:variable name="reportWID" select="wd:Tenanted_Report_Definition_Reference/wd:ID[@wd:type = 'WID']"/>
                            <xsl:for-each select="wd:Tenanted_Report_Definition_Data[contains($p.convert.list,$reportWID) or not(exists(wd:Tenanted_Report_Column_Data/wd:External_Field_Reference/wd:ID[@wd:type='Calculated_Field_ID' and contains(substring-before(text(),' - '),' / ')]))]">
                                <xsl:copy-of select="parent::node()"/>
                            </xsl:for-each>
                        </xsl:for-each>
                    </wd:Response_Data>
                </wd:Get_Tenanted_Report_Definitions_Response>
            </env:Body>
        </env:Envelope>
    </xsl:template>
</xsl:stylesheet>
