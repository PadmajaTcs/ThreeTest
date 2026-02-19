<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:this="urn:this"
    exclude-result-prefixes="xs map this env" version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.Submit"/>
    
    <!-- Adds submit node to all data nodes. If it is not in the submit operation it won't copy it (except Customer Invoice)-->
    <xsl:template
        match="
        wd:Ad_Hoc_Project_Time_Transaction_Data |
        wd:Customer_Contract_Data |
        wd:Customer_Invoice_Adjustment_Data |
        wd:Customer_Data |
        wd:Usage_Based_Transaction_Data |
        wd:Sales_Item_Data |
        wd:Ad_hoc_Bank_Transaction_Data |
        wd:Ad_Hoc_Payee_Data |
        wd:Ad_hoc_Payment_Data |
        wd:Bank_Account_Data |
        wd:Customer_Payment_Data |
        wd:Customer_Deposit_Data |
        wd:Business_Unit_Data |
        wd:Accounting_Journal_Data |
        wd:Supplier_Data |
        wd:Purchase_Order_Data |
        wd:Receipt_Data |
        wd:Requisition_Data |
        wd:Organization_Data |
        wd:Direct_Debit_Mandate_Data |
        wd:Sales_Item_Data |
        wd:Supplier_Invoice_Data |
        wd:Project_Plan_Data |
        wd:Applicant_Data |
        wd:Billing_Schedule_Data |
        wd:Customer_Invoice_Data">
        
        <xsl:element name="wd:{local-name()}">
            <xsl:if test="$p.Submit = '1' or $p.Submit='null'">
                <wd:Submit>
                    <xsl:value-of select="$p.Submit"/>
                </wd:Submit>
                
            </xsl:if>
            <xsl:copy-of select="*[local-name()!='Submit']"/>
        </xsl:element>
        
    </xsl:template>
    
</xsl:stylesheet>
