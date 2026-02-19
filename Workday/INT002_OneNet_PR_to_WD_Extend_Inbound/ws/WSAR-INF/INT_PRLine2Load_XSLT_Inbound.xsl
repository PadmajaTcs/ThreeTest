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
    <xsl:param name="Header.id"/>
    <xsl:param name="Line1.id"/>
   
    <xsl:template match="/">
        <j:map>
            <xsl:apply-templates select="Lines/Line2/copy-of()" mode="in-memory"/>
        </j:map>
    </xsl:template>    
    <xsl:template match="Line2" mode="in-memory">
        <j:map key="goodsRequest">
            <j:string key="id"><xsl:value-of select="$Header.id"/></j:string>
        </j:map>
        <j:map key="additionalLineDetails1">
            <j:string key="id"><xsl:value-of select="$Line1.id"/></j:string>
        </j:map>
        <j:string key="internalMemo"><xsl:value-of select="internalMemo"/></j:string>
        <j:string key="erPortalRequestLineNumber"><xsl:value-of select="erPortalRequestLineNumber"/></j:string>  
        <j:map key="lineStatus">
            <j:string key="id"><xsl:value-of select="'GoodsRequests_lmwmzz_GoodsRequisitionAttributes_ID=Status_Draft'"/></j:string>
        </j:map>        
        <j:number key="unitCostAmount"><xsl:value-of select="unitCostAmount"/></j:number>                    
    </xsl:template>
</xsl:stylesheet>
