<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="http://this.com"
    exclude-result-prefixes="xs math this"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <xsl:param name="globalApiVersion"/>
    <xsl:param name="auto.complete" as="xs:boolean" select="true()"/>
    
    <xsl:template match="wd:Report_Data">
        <root>
            <xsl:apply-templates select="wd:Report_Entry/copy-of()"/>
        </root>
    </xsl:template>
    
    <xsl:template match="wd:Report_Entry">
        <wd:Unpost-Reverse_Accounting_Journal_Request
            xmlns:wd="urn:com.workday/bsvc"
            wd:version="{$globalApiVersion}">
            
            <wd:Financials_Business_Process_Parameters>
                <wd:Auto_Complete><xsl:value-of select="$auto.complete"/></wd:Auto_Complete>
            </wd:Financials_Business_Process_Parameters>
            
            <wd:Accounting_Journal_Reference>
                <wd:ID wd:type="WID"><xsl:value-of select="wd:Journal/wd:ID[@wd:type='WID']"/></wd:ID>
            </wd:Accounting_Journal_Reference>
        </wd:Unpost-Reverse_Accounting_Journal_Request>
    </xsl:template>
</xsl:stylesheet>
