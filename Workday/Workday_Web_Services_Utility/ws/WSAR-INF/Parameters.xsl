<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:this="urn:this"
    exclude-result-prefixes="xs map this env" version="3.0">
    
    <xsl:mode on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.SubmitOperation"/>
    <xsl:param name='p.OperationConcat'/>
    <xsl:param name="p.Parameter1"/>
    <xsl:param name="p.Parameter2"/>
    <xsl:param name="p.Parameter3"/>
    <xsl:param name="p.Parameter4"/>
    
    <!-- 
        Parameter 1 generic
    -->
    
    <xsl:template
        match="wd:Suppliers_Invoice_Number[($p.SubmitOperation = 'Submit_Supplier_Invoice_Request' or $p.SubmitOperation = 'Import_Supplier_Invoice_Request') and $p.Parameter1]
        | wd:Customer_Invoice_ID[($p.SubmitOperation = 'Submit_Customer_Invoice_Request' or $p.SubmitOperation = 'Import_Customer_Invoice_Request') and $p.Parameter1]
        | wd:Project_Name[$p.SubmitOperation = 'Submit_Project_Request' and $p.Parameter1]">
        <xsl:element name="wd:{local-name()}">
            <xsl:value-of select= "$p.Parameter1"/>
        </xsl:element>
    </xsl:template>
    
    <!-- 
        Parameter 1 WID related
    -->
    
    <xsl:template
        match="wd:Contract_Line_Reference[$p.SubmitOperation = 'Submit_Billing_Schedule_Request' and $p.Parameter1] |
        wd:Line_Reference[$p.SubmitOperation = 'Submit_Billing_Schedule_Request' and $p.Parameter1]">
        <xsl:element name="wd:{local-name()}">
            <xsl:value-of select= "$p.Parameter1"/>
        </xsl:element>
    </xsl:template>
    
    
    <!-- 
        Parameter 2
    -->
    
    <xsl:template
        match="wd:Invoice_Number[($p.SubmitOperation = 'Submit_Supplier_Invoice_Request' or $p.SubmitOperation = 'Import_Supplier_Invoice_Request') and $p.Parameter2]
        | wd:Invoice_Number[($p.SubmitOperation = 'Submit_Customer_Invoice_Request' or $p.SubmitOperation = 'Import_Customer_Invoice_Request') and $p.Parameter2]">
        <xsl:element name="wd:{local-name()}">
            <xsl:value-of select= "$p.Parameter2"/>
        </xsl:element>
    </xsl:template>
    
    
</xsl:stylesheet>
