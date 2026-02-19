<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" 
exclude-result-prefixes="#all" version="3.0">

    <xsl:param name="p.web.service.version"/>

    <xsl:output method="xml" indent="no"/>
<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

    <xsl:template match="/">
        <env:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:bsvc="urn:com.workday/bsvc">
            <env:Header/>
            <env:Body>
                
                
                 <wd:Get_Period_Schedules_Request>
                
                    <wd:Request_References>
                    <xsl:apply-templates/>
                    <!-- 
                              <xsl:for-each select="env:Envelope/env:Body/wd:Get_Time_Off_Plans_Response/wd:Response_Data/wd:Time_Off_Plan/wd:Time_Off_Plan_Data/wd:Period_Schedule_Reference">
                            <wd:Period_Schedule_Reference>
                                
                                <wd:ID wd:type="Period_Schedule_ID"><xsl:value-of select="wd:ID[@wd:type='Period_Schedule_ID']"/></wd:ID>
                            </wd:Period_Schedule_Reference>
                        </xsl:for-each>
                        -->
                    </wd:Request_References>
                </wd:Get_Period_Schedules_Request>
            </env:Body>
        </env:Envelope>
    </xsl:template>
    
    <xsl:template match="wd:Period_Schedule_Reference">
     <wd:Period_Schedule_Reference>
                                
                                <wd:ID wd:type="Period_Schedule_ID"><xsl:value-of select="wd:ID[@wd:type='Period_Schedule_ID']"/></wd:ID>
                            </wd:Period_Schedule_Reference>
    </xsl:template>
    
</xsl:stylesheet>
