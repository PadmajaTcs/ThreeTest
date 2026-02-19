<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    <xsl:param name="p.TaxOptionID"/>
    <xsl:param name="p.TaxRateType"/>

    <!-- Only apply tax point date if the tax point type is Goods/Service Delivery Date-->
    <xsl:template match="wd:Tax_Point_Date[$p.TaxRateType!='DELIVERY_DATE']"/>


    <!-- Remove tax amount if tax option is set to calculate tax -->
    <xsl:template match="wd:Tax_Amount[$p.TaxOptionID = 'CALC_TAX_DUE']"/>
    

</xsl:stylesheet>
