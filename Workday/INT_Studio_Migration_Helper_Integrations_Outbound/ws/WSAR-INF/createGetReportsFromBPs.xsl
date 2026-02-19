<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="2.0">
    
    <xsl:param name="p.web.service.version"/>
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:template match="/">
        <wd:Get_Tenanted_Report_Definitions_Request xmlns:wd="urn:com.workday/bsvc" wd:version="{$p.web.service.version}">
            <wd:Request_References>
                <xsl:for-each select="//wd:Custom_Report_Data_Source_Data/wd:Custom_Report_Definition_Reference">
                    <wd:Tenanted_Report_Definition_Reference>
                        <wd:ID wd:type="WID">
                            <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                        </wd:ID>
                    </wd:Tenanted_Report_Definition_Reference>
                </xsl:for-each>
                 <xsl:for-each select="//wd:Tenanted_Report_Definition_Reference">
                    <wd:Tenanted_Report_Definition_Reference>
                        <wd:ID wd:type="WID">
                            <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                        </wd:ID>
                    </wd:Tenanted_Report_Definition_Reference>
                </xsl:for-each>
            </wd:Request_References>
        </wd:Get_Tenanted_Report_Definitions_Request>
    </xsl:template>
</xsl:stylesheet>
