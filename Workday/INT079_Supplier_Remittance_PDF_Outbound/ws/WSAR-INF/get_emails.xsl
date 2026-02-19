<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday.report/CR_INT_79_Invoices_for_Remittance"
    exclude-result-prefixes="xs wd"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:output method="xml" encoding="UTF-8" indent="false"/>
    
    
    <xsl:template match="/wd:Report_Data">
        <root>
            <xsl:apply-templates select="wd:Report_Entry/copy-of()" mode="in-memory"/>
        </root>
    </xsl:template>
    
    <xsl:template match="wd:Report_Entry" mode="in-memory">
        <xsl:choose>
            <xsl:when test="wd:Is_PO_Inv = '1'">
                <xsl:if test="wd:Purchase_Orders_group/wd:Order-From_Email">
                    <email><xsl:value-of select="wd:Purchase_Orders_group/wd:Order-From_Email/@wd:Descriptor"/></email>
                </xsl:if>
                <xsl:if test="wd:Supplier_Connection_group/wd:RemitTo_Email">
                    <email><xsl:value-of select="wd:Supplier_Connection_group/wd:RemitTo_Email/@wd:Descriptor"/></email>
                </xsl:if>
                <xsl:if test="wd:Purchase_Orders_group/wd:PO_Req_Email">
                    <email><xsl:value-of select="wd:Purchase_Orders_group/wd:PO_Req_Email"/></email>
                </xsl:if>
                <xsl:if test="wd:Purchase_Orders_group/wd:Buyer_Email">
                    <email><xsl:value-of select="wd:Purchase_Orders_group/wd:Buyer_Email"/></email>
                </xsl:if>
            </xsl:when>
            <xsl:otherwise>
                <xsl:if test="wd:Supplier_Connection_group/wd:RemitTo_Email">
                    <email><xsl:value-of select="wd:Supplier_Connection_group/wd:RemitTo_Email/@wd:Descriptor"/></email>
                </xsl:if>
                <xsl:if test="wd:Invoice_Created_By_group/wd:Inv_Email">
                    <email><xsl:value-of select="wd:Invoice_Created_By_group/wd:Inv_Email"/></email>
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
</xsl:stylesheet>