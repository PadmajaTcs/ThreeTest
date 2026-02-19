<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" exclude-result-prefixes="#all"
    xmlns:lt="http://workday.com/2001/CodeSchema"
    xmlns:j="http://www.w3.org/2005/xpath-functions"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"     
    version="3.0">
    <xsl:output method="xml" encoding="UTF-8"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
   
    <xsl:param name="Integration_Run_Date"/>
    <xsl:param name="RequestId"/>
   
    <xsl:template match="/">
        <j:map>
            <xsl:apply-templates select="MLC/Header/copy-of()" mode="in-memory"/>
        </j:map>
    </xsl:template>    
    <xsl:template match="Header" mode="in-memory">
        <j:string key="requestNumber"><xsl:value-of select="replace($RequestId,'COMPANY',substring-after(companyCd,'-'))"/></j:string>
        <j:map key="company">
            <j:string key="id">
                <xsl:value-of select="company/id"/>
            </j:string>
        </j:map>
        <j:string key="externalRequestingOrganization"><xsl:value-of select="externalRequestingOrganization"/></j:string>
        <j:string key="oneERPortalRequestNumber"><xsl:value-of select="oneERPortalRequestNumber"/></j:string>
        <j:string key="requestedDeliveryDate"><xsl:value-of select="requestedDeliveryDate"/></j:string>
        <xsl:if test="not(emergencyEvent='' or not(exists(emergencyEvent)))">
        <j:string key="emergencyEvent"><xsl:value-of select="emergencyEvent"/></j:string>
        </xsl:if>
        <j:string key="internalMemo"><xsl:value-of select="internalMemo"/></j:string>
        <xsl:if test="not(purposeCode='' or not(exists(purposeCode)))">
        <j:string key="purposeCode"><xsl:value-of select="purposeCode"/></j:string>
        </xsl:if>
        <j:map key="shipToAddress">
            <j:string key="id">
                <xsl:value-of select="shipToAddress/id"/>
            </j:string>
        </j:map>
        <j:string key="overallStatus"><xsl:value-of select="'Draft'"/></j:string>
    </xsl:template>
</xsl:stylesheet>
