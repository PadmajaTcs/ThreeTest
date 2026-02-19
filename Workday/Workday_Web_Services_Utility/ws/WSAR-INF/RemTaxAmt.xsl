<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    <xsl:param name="p.TaxOptionID"/>
    <xsl:param name="p.Parameter1"/>
    <xsl:param name="p.Parameter2"/>


    <!-- 
        Replacing values
    -->
    <xsl:template match="wd:Suppliers_Invoice_Number">
            <wd:Suppliers_Invoice_Number>
                <xsl:value-of select="$p.Parameter1"/>
            </wd:Suppliers_Invoice_Number>
    </xsl:template>
    
    <xsl:template match="wd:Invoice_Number">
            <wd:Invoice_Number>
                <xsl:value-of select="$p.Parameter2"/>
            </wd:Invoice_Number>
    </xsl:template>

    <!-- Only apply tax point date if the tax point type is Goods/Service Delivery Date-->
    <xsl:template match="wd:Tax_Code_Data" mode="in-memory">
        <xsl:variable name="v.TaxPointDate" select="wd:Tax_Point_Date_Type_Reference/wd:ID[@wd:type='Tax_Point_Date_Type_ID']"/>
        
        <xsl:apply-templates select="*[local-name() != 'Tax_Point_Date']" mode="in-memory"/>
        
        <xsl:if test="$v.TaxPointDate='DELIVERY_DATE'">
            <xsl:copy-of select="wd:Tax_Point_Date"/>
        </xsl:if>

    </xsl:template>


    <!-- Remove tax amount if tax option is set to calculate tax -->
    <xsl:template match="wd:Tax_Amount[$p.TaxOptionID = 'CALC_TAX_DUE']" mode="in-memory"/>
    

</xsl:stylesheet>
