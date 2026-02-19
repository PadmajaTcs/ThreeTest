<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday.report/CR_INT_79_Payments_Lookup"
    exclude-result-prefixes="xs wd"
    version="3.0">
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    
    <xsl:template match="/wd:Report_Data">
        <root>
            <xsl:for-each select="wd:Report_Entry/wd:Invoices_Paid_group" >
                <xsl:value-of select="wd:Supp_Inv/wd:ID[@wd:type='WID']"/>
                <xsl:if test="position() != last()">
                    <xsl:text>!</xsl:text>
                </xsl:if>
            </xsl:for-each>
        </root>
    </xsl:template>
    

    
</xsl:stylesheet>