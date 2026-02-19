<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="getAllIntSys"/>
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
    
   
            <wd:Get_Integration_System_Users_Request xmlns:wd="urn:com.workday/bsvc">
            <xsl:if test="$getAllIntSys=false()">
              <!--  <wd:Request_References>
                   <xsl:apply-templates/>                
                </wd:Request_References>-->
                <wd:Integration_System_Request_Criteria>
                    <xsl:apply-templates/>                     
                </wd:Integration_System_Request_Criteria>
               </xsl:if>
            </wd:Get_Integration_System_Users_Request>
    </xsl:template>
    
  <!--  <xsl:template match="wd:Integration_System_ID">
        <wd:Integration_System_Reference>
            <wd:ID wd:type="Integration_System_ID"><xsl:value-of select="."/></wd:ID>
        </wd:Integration_System_Reference>
    </xsl:template>-->
    
    
    <xsl:template match="wd:User_Name | wd:ID[@wd:type='WorkdayUserName']">
        <wd:System_User_Reference>
            <wd:ID wd:type="WorkdayUserName"><xsl:value-of select="."/></wd:ID>
        </wd:System_User_Reference>
    </xsl:template>
</xsl:stylesheet>