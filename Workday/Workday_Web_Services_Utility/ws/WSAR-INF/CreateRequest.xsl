<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">

    <xsl:mode on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode name="conditional-copy" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>

    <xsl:param name="p.SubmitOperation"/>
    <xsl:param name="p.GetOperation"/>

    <!-- Ignore list of the elements -->
    <xsl:accumulator name="PermittedElements" as="map(xs:string,xs:boolean)" initial-value="map{}">
        <xsl:accumulator-rule
            match="/*/*[ends-with(local-name(), '_Request')]//*[not(self::wd:ID or
            self::wd:Bill_To_Address_Data or
            self::wd:Customer_Payment_for_Invoices_Reference_ID or
            self::wd:Customer_Deposit_Reference)]"
            select="map:put($value, local-name(), true())"/>
    </xsl:accumulator>


    <!-- Match can't be done dynamically need to add header node here -->
    <xsl:template
        match="
            wd:Response_Data/wd:Ad_Hoc_Project_Transaction |
            wd:Response_Data/wd:Customer_Contract |
            wd:Response_Data/wd:Customer_Invoice |
            wd:Response_Data/wd:Customer |
            wd:Response_Data/wd:Usage_Based_Transaction |
            wd:Response_Data/wd:Sales_Item |
            wd:Response_Data/wd:Ad_Hoc_Bank_Transaction |
            wd:Response_Data/wd:Ad_Hoc_Payee |
            wd:Response_Data/wd:Ad_hoc_Payment |
            wd:Response_Data/wd:Bank_Account |
            wd:Response_Data/wd:Customer_Invoice |
            wd:Response_Data/wd:Customer_Payment |
            wd:Response_Data/wd:Customer_Deposit">
        <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:bsvc="urn:com.workday/bsvc">
            <soapenv:Body>
                <xsl:element name="wd:{$p.SubmitOperation}">

                    <!-- Don't include Business Process parameters if it's not a submit -->
                    <xsl:if test="not(starts-with($p.SubmitOperation, 'Put_'))">
                        <wd:Business_Process_Parameters>
                            <wd:Auto_Complete>true</wd:Auto_Complete>
                        </wd:Business_Process_Parameters>
                    </xsl:if>

                    <!-- Match can't be done dynamically need to add child node here -->
                    <xsl:apply-templates
                        select="
                            wd:Ad_Hoc_Project_Time_Transaction_Data |
                            wd:Customer_Contract_Data |
                            wd:Customer_Invoice_Data |
                            wd:Customer_Data |
                            wd:Usage_Based_Transaction_Data |
                            wd:Sales_Item_Data |
                            wd:Ad_Hoc_Bank_Transaction_Data |
                            wd:Ad_Hoc_Payee_Data |
                            wd:Ad_hoc_Payment_Data |
                            wd:Bank_Account_Data |
                            wd:Customer_Payment_Data |
                            wd:Customer_Deposit_Data"
                        mode="conditional-copy"/>
                </xsl:element>
            </soapenv:Body>
        </soapenv:Envelope>
    </xsl:template>

    <xsl:template
        match="*[not(self::wd:ID or accumulator-before('PermittedElements')(local-name()))]"
        mode="conditional-copy"/>

</xsl:stylesheet>
