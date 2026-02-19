<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" exclude-result-prefixes="#all" version="2.0">
    
    <xsl:param name="p.web.service.version"/>
    
    <xsl:output method="xml" indent="yes"/>
    <xsl:template match="/">
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:wsse="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd">
            <env:Body>
                <wd:Launch_Integration_Event_Request xmlns:wd="urn:com.workday/bsvc" wd:version="{$p.web.service.version}">
                    <xsl:copy-of select="env:Envelope/env:Body/wd:Get_Integration_Events_Response/wd:Response_Data/wd:Integration_Event/wd:Integration_Event_Data/wd:Integration_System_Reference"/>
                    <wd:Invoke_Integration_As_Current_User>true</wd:Invoke_Integration_As_Current_User>
                    <xsl:for-each select="env:Envelope/env:Body/wd:Get_Integration_Events_Response/wd:Response_Data/wd:Integration_Event/wd:Integration_Event_Data/wd:Integration_Runtime_Parameter_Data">
                        <wd:Integration_Launch_Parameter_Data>
                            <wd:Launch_Parameter_Reference>
                                <wd:ID wd:parent_id="{wd:Launch_Configurable_Name}" wd:parent_type="Integration_System_ID" wd:type="Launch_Parameter_Name">
                                    <xsl:value-of select="wd:Parameter_Name/@wd:Label"/>
                                </wd:ID>
                            </wd:Launch_Parameter_Reference>
                            <wd:Launch_Parameter_Value_Data>
                                <xsl:for-each select="child::node()">
                                    <xsl:choose>
                                        <!-- skip if not Instance_Set_Reference -->
                                        <xsl:when test="local-name() != 'Instance_Set_Reference'">
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <wd:Instance_Reference>
                                                <xsl:copy-of select="./wd:ID[@wd:type = 'WID']"/>
                                            </wd:Instance_Reference>
                                        </xsl:otherwise>
                                    </xsl:choose>
                                </xsl:for-each>
                            </wd:Launch_Parameter_Value_Data>
                        </wd:Integration_Launch_Parameter_Data>
                    </xsl:for-each>
                </wd:Launch_Integration_Event_Request>
            </env:Body>
        </env:Envelope>
    </xsl:template>
</xsl:stylesheet>
