<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="2.0">

    <xsl:param name="p.web.service.version"/>

    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="/">
        <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:bsvc="urn:com.workday/bsvc">
            <soapenv:Header/>
            <soapenv:Body>
                
                
                 <bsvc:Get_Balance_Periods_Request>
                
                    <bsvc:Request_References>
                              <xsl:for-each select="env:Envelope/env:Body/wd:Get_Time_Off_Plans_Response/wd:Response_Data/wd:Time_Off_Plan/wd:Time_Off_Plan_Data/wd:Balance_Period_Reference">
                            <bsvc:Balance_Period_Reference>
                                <!--Zero or more repetitions:-->
                                <bsvc:ID bsvc:type="Balance_Period_ID"><xsl:value-of select="wd:Balance_Period"/></bsvc:ID>
                            </bsvc:Balance_Period_Reference>
                        </xsl:for-each>
                    </bsvc:Request_References>
                </bsvc:Get_Balance_Periods_Request>
            </soapenv:Body>
        </soapenv:Envelope>
    </xsl:template>
</xsl:stylesheet>
