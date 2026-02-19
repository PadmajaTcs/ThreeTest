<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">

    <xsl:param name="p.web.service.version"/>

    <xsl:output method="xml" indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
    
                
                 <wd:Get_Time_Offs_Request>
                
                    <wd:Request_References>
                        <xsl:apply-templates/>
                            
                    </wd:Request_References>
                </wd:Get_Time_Offs_Request>
        
    </xsl:template>
    
    <xsl:template match="wd:Subtracts_from_Time_Off_Plan/wd:Time_Off">
        
            <wd:Time_Off_Reference>
                        <wd:ID wd:type="Time_Off_Code"><xsl:value-of select="wd:Calculation_Reference_Data/@wd:ID"/></wd:ID>
            </wd:Time_Off_Reference>
        
    </xsl:template>
    
   <!-- <xsl:for-each select="env:Envelope/env:Body/wd:Get_Time_Off_Plans_Response/wd:Response_Data/wd:Time_Off_Plan/wd:Time_Off_Plan_Data/wd:Subtracts_from_Time_Off_Plan/wd:Time_Off">
        <bsvc:Time_Off_Reference>
            <!-\-Zero or more repetitions:-\->
            <bsvc:ID bsvc:type="Time_Off_Code"><xsl:value-of select="wd:Calculation_Reference_Data/@wd:ID"/></bsvc:ID>
        </bsvc:Time_Off_Reference>
    </xsl:for-each>
    -->
    
</xsl:stylesheet>
