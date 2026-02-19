<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
    xmlns:guid="java:java.util.UUID" 
xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="env guid" version="3.0">

        <xsl:output method="xml" indent="no"/>
    
    <xsl:param name="p.web.service.version"/>
    
    
       <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
        <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy"/>
    
    
    <xsl:template match="/">
        <wd:Get_Integration_System_Security_Groups__Unconstrained__Request>
            <wd:Request_Criteria>
                <xsl:apply-templates/>    
            </wd:Request_Criteria>
        </wd:Get_Integration_System_Security_Groups__Unconstrained__Request>
    </xsl:template>
    
    <xsl:template match="wd:User_Name | wd:ID[@wd:type='WorkdayUserName']">
        <wd:Integration_System_User_Reference>
            <wd:ID wd:type='WorkdayUserName'><xsl:value-of select="."/></wd:ID>
        </wd:Integration_System_User_Reference>
       
    </xsl:template>
    
   
</xsl:stylesheet>
