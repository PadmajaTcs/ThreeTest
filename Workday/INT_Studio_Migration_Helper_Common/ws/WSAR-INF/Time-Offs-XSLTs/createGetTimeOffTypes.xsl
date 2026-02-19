<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">

    <xsl:param name="p.web.service.version"/>

    <xsl:output method="xml" indent="no"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>

    <xsl:template match="/">
     
                
                 <wd:Get_Time_Off_Types_Request>
                
                    <wd:Request_References wd:Skip_Non_Existing_Instances="false">
                    <xsl:apply-templates/>
                    <!-- 
                              <xsl:for-each select="env:Envelope/env:Body/wd:Get_Time_Offs_Response/wd:Response_Data/wd:Time_Off/wd:Time_Off_Data/wd:Time_Off_Type_Reference">
                            <wd:Time_Off_Type_Reference>
                               
                                <wd:ID wd:type="WID"><xsl:value-of select="wd:ID[@wd:type = 'WID']"/></wd:ID>
                            </wd:Time_Off_Type_Reference>
                        </xsl:for-each>
                        -->
                    </wd:Request_References>
                </wd:Get_Time_Off_Types_Request>
        
    </xsl:template>
    
    <xsl:template match="wd:Time_Off_Type_Reference">
     <wd:Time_Off_Type_Reference>
                               
                                <wd:ID wd:type="Time_Off_Type_ID"><xsl:value-of select="wd:ID[@wd:type = 'Time_Off_Type_ID']"/></wd:ID>
                            </wd:Time_Off_Type_Reference>
    </xsl:template>
    
</xsl:stylesheet>
