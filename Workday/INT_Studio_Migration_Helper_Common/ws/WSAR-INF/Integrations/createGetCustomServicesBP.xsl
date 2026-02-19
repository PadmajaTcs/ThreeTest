<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" version="3.0">
    
    <xsl:param name="p.web.service.version"/>
    <xsl:param name="getAllIntSys" select="false()"/>
    <xsl:output method="xml" indent="no"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
      
                <wd:Get_Custom_Integration_Services_Request>
                    <xsl:if test="xsd:boolean($getAllIntSys)=false()">
                    <wd:Request_References>
                    	<xsl:apply-templates/>
                    	<!-- 
                        <xsl:for-each select="//wd:Business_Process_Definition_Data/wd:Business_Process_Step_Data/wd:Document_Delivery_Configuration_Data[exists(wd:Transports_Using_Delivery_Configuration_Reference/wd:ID[@wd:type = 'Integration_Service_Name'])]">
                            <wd:Custom_Integration_Service_Reference>
                                <wd:ID wd:type="WID"><xsl:value-of select="wd:Transports_Using_Delivery_Configuration_Reference/wd:ID[@wd:type = 'WID']"/></wd:ID>
                            </wd:Custom_Integration_Service_Reference>
                        </xsl:for-each>
                       -->
                    </wd:Request_References>
                    </xsl:if>
                </wd:Get_Custom_Integration_Services_Request>
         
    </xsl:template>
    
    <xsl:template match="wd:Request_References">
    		<xsl:copy-of select="child::*"/>
    </xsl:template>
    
</xsl:stylesheet>
