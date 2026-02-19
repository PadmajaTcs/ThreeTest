<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs" version="3.0">
    
    <xsl:mode on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.GetOperation"/>
    <xsl:param name="p.Version"/>
    <xsl:param name="p.WID"/>
    
    <!-- ////////////////////////////////////////////////////////////////////////////////////////// -->
    <!--                                                                                            -->
    <!-- CreateGetRqst.xslt used in Workday Web Services Utility                                     -->
    <!-- Detailed steps on how to modify this xslt are listed here:                                 -->
    <!-- https://confluence.workday.com/display/~voltaire.wang/Workday+Web+Services+Utility+WSU     -->
    <!--                                                                                            -->
    <!-- ////////////////////////////////////////////////////////////////////////////////////////// -->
    
    <xsl:template match="wd:Request_References">
        <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:bsvc="urn:com.workday/bsvc">
            <soapenv:Body>
                <xsl:element name="wd:{$p.GetOperation}">
                    <wd:Request_References>
                        <xsl:element name="wd:{$ReplacementGroupElementMap($p.GetOperation)}">
                            <wd:ID wd:type="WID">
                                <xsl:value-of select="$p.WID"/>
                            </wd:ID>
                        </xsl:element>
                    </wd:Request_References>
                </xsl:element>
            </soapenv:Body>
        </soapenv:Envelope>
    </xsl:template>
    
    <!-- 
        This variable contains a mapping from get web service name as the reference values are different depending upon the web service operation.
        If you are adding a new get/submit combination, you need to add the reference of what you are adding here.
    -->
    
    <xsl:variable name="ReplacementGroupElementMap" as="map(xs:string,xs:string)"
        select="map{
        'Get_Ad_Hoc_Project_Transactions_Request':'Ad_Hoc_Project_Transaction_Reference',
        'Get_Customer_Contracts_Request':'Customer_Contract_Reference',
        'Get_Customer_Invoices_Request':'Customer_Invoice_Reference',
        'Get_Customers_Request':'Customer_Reference',
        'Get_Usage_Based_Transactions_Request':'Usage_Based_Transaction_Reference',
        'Get_Sales_Items_Request':'Sales_Item_Reference',
        'Get_Ad_hoc_Bank_Transactions_Request':'Ad_hoc_Bank_Transaction_Reference',
        'Get_Ad_Hoc_Payees_Request':'Ad_Hoc_Payee_Reference',
        'Get_Ad_hoc_Payments_Request':'Ad_hoc_Payment_Reference',
        'Get_Bank_Accounts_Request':'Bank_Account_Reference',
        'Get_Customer_Payments_Request':'Customer_Payment_Reference',
        'Get_Customer_Deposits_Request':'Customer_Deposit_Reference',
        'Get_Business_Units_Request':'Business_Unit_Reference',
        'Get_Journals_Request':'JournalEntryReference',
        'Get_Suppliers_Request':'Supplier_Reference',
        'Get_Purchase_Orders_Request':'Purchase_Order_Reference',
        'Get_Receipts_Request':'Receipt_Reference',
        'Get_Requisitions_Request':'Requisition_Reference',
        'Get_Organizations_Request':'Organization_Reference',
        'Get_Direct_Debit_Mandates_Request':'Direct_Debit_Mandate_Reference',
        'Get_Supplier_Invoices_Request':'Supplier_Invoice_Reference',
        'Get_Project_Plans_Request':'Project_Reference',
        'Get_Applicants_Request':'Applicant_Reference',
        'Get_Billing_Schedules_Request':'Billing_Schedule_Reference',
        'Get_Projects_Request':'Project_Reference',
        'Get_Integration_Systems_Request':'Integration_System_Reference',
        'Get_Awards_Request':'Award_Reference'}"/>
    
    
</xsl:stylesheet>
