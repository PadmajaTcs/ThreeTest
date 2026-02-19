<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:this="urn:this"
    exclude-result-prefixes="xs map this env" version="3.0">
    
    <xsl:mode on-no-match="shallow-copy"/>
    <xsl:mode name="in-memory" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.SubmitOperation"/>
    <xsl:param name="p.OperationConcat"/>
    <xsl:param name="p.Parameter1"/>
    <xsl:param name="p.Parameter2"/>
    <xsl:param name="p.Parameter3"/>
    <xsl:param name="p.Parameter4"/>
    
    <!-- 
        Customer Invoices
    -->
    
    <xsl:template match="wd:Additional_Tax_Data">
        <wd:Additional_Tax_Data>
            <xsl:variable name="p.TaxPointDateType"
                select="wd:Tax_Point_Date_Type_Reference/wd:ID[@wd:type = 'Tax_Point_Date_Type_ID']"/>
            
            <xsl:apply-templates mode="in-memory">
                <xsl:with-param name="p.TaxPointDateType"/>
            </xsl:apply-templates>
            
        </wd:Additional_Tax_Data>
    </xsl:template>
    
    <!-- 
        Supplier Invoices and Purchase Orders
    -->
    <xsl:template match="wd:Supplier_Invoice_Data | wd:Purchase_Order_Data">
        <xsl:variable name="p.TaxOptionID"
            select="wd:Default_Tax_Option_Reference/wd:ID[@wd:type = 'Tax_Option_ID']"/>
        <xsl:variable name="p.TaxPointDateType"
            select="wd:Tax_Rate_Data/wd:Tax_Point_Date_Type_Reference/wd:ID[@wd:type = 'Tax_Point_Date_Type_ID']"/>
        
        <xsl:element name="wd:{local-name()}">
            <xsl:apply-templates select="wd:Tax_Point_Date" mode="in-memory">
                <xsl:with-param name="p.TaxPointDateType"/>
            </xsl:apply-templates>
            
            <xsl:apply-templates select="wd:Tax_Amount" mode="in-memory">
                <xsl:with-param name="p.TaxOptionID"/>
            </xsl:apply-templates>
            
            <xsl:apply-templates select="*[local-name() != 'Tax_Point_Date' and local-name() != 'Tax_Amount']" mode="in-memory"/>
        </xsl:element>
        
    </xsl:template>
    
    
    <!-- 
        Tax_Point_Date
    -->
    
    <xsl:template match="wd:Tax_Point_Date" mode="in-memory">
        <xsl:param name="p.TaxPointDateType"/>
        
        <xsl:if test="$p.TaxPointDateType = 'DELIVERY_DATE'">
            <xsl:copy-of select="."/>
        </xsl:if>
        
    </xsl:template>
    
    <!-- 
        Tax_Option_ID
    -->
    
    <xsl:template match="wd:Tax_Amount" mode="in-memory">
        <xsl:param name="p.TaxOptionID"/>
        
        <xsl:if test="$p.TaxOptionID = 'ENTER_TAX_DUE'">
            <xsl:copy-of select="."/>
        </xsl:if>
        
    </xsl:template>
    
    
</xsl:stylesheet>
