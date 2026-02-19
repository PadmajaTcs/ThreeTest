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
   
    <xsl:template match="/">
        <j:map>
            <xsl:apply-templates select="MLC/Line1/copy-of()" mode="in-memory"/>
        </j:map>
    </xsl:template>    
    <xsl:template match="Line1" mode="in-memory">
        <j:map key="goodsRequest">
            <j:string key="id"><xsl:value-of select="$Header.id"/></j:string>
        </j:map>   
        <j:string key="requestedDeliveryDate"><xsl:value-of select="requestedDeliveryDate"/></j:string>
        <j:string key="genericItem"><xsl:value-of select="genericItem"/></j:string>
        <xsl:if test="not(purchaseItem/id='' or not(exists(purchaseItem/id)))">
        <j:map key="purchaseItem">
            <j:string key="id">
                <xsl:value-of select="purchaseItem/id"/>
            </j:string>
        </j:map>
        </xsl:if>
        <j:number key="requestedQuantity"><xsl:value-of select="requestedQuantity"/></j:number>
        <j:string key="unitOfMeasure"><xsl:value-of select="unitOfMeasure"/></j:string>        
        <j:map key="unitCost">
            <j:number key="value">
                <xsl:value-of select="unitCost/value"/>
            </j:number>
            <j:string key="currency"><xsl:value-of select="unitCost/currency"/></j:string>
        </j:map>
        <j:map key="totalAmount">
            <j:number key="value">
                <xsl:value-of select="totalAmount/value"/>
            </j:number>
            <j:string key="currency"><xsl:value-of select="totalAmount/currency"/></j:string>
        </j:map>
        <xsl:if test="not(supplierShippingTerm='' or not(exists(supplierShippingTerm)))">
        <j:string key="supplierShippingTerm"><xsl:value-of select="supplierShippingTerm"/></j:string>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
