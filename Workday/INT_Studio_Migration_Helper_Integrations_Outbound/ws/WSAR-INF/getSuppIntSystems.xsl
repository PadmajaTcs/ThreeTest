<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="2.0">
    
    <xsl:param name="p.web.service.version"/>    
    
    <xsl:output method="xml" indent="yes" />
    
    <xsl:template match="File">
        <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc">
            <soapenv:Header/>
            <soapenv:Body>
                <wd:GetAll_Integration_Systems_Request xmlns:wd="urn:com.workday/bsvc" wd:version="{$p.web.service.version}">
                    <wd:Request_References>
                        <xsl:for-each select="records/record">
                            <wd:Integration_System_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="col3" />
                                </wd:ID>
                            </wd:Integration_System_Reference>
                        </xsl:for-each>
                    </wd:Request_References>
                    <wd:Response_Filter>
                        <wd:Page>1</wd:Page>
                        <wd:Count>999</wd:Count>
                    </wd:Response_Filter>
                </wd:GetAll_Integration_Systems_Request>
            </soapenv:Body>
        </soapenv:Envelope>
    </xsl:template>
</xsl:stylesheet>
