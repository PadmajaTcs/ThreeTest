<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.LedgerTypeReference"/>
    
    <xsl:template match="wd:Journal_Entry_Data/wd:Currency_Reference">
        <wd:Currency_Reference>
            <xsl:copy-of select="*"/>
        </wd:Currency_Reference>
        <wd:Ledger_Type_Reference>
            <!--Zero or more repetitions:-->
            <wd:ID wd:type="WID"><xsl:value-of select="$p.LedgerTypeReference"/></wd:ID>
        </wd:Ledger_Type_Reference>
    </xsl:template>
    
</xsl:stylesheet>
