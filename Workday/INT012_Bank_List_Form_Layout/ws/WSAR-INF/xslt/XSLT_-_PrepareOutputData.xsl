<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs" expand-text="yes" version="3.0">
    
    <xsl:mode on-no-match="shallow-skip"/>
    
    <xsl:output indent="yes"/>
    
    <xsl:variable name="BankAccount" select="Results/env:Envelope/env:Body/wd:Get_Payment_Messages_Response/wd:Response_Data/wd:Payment_Message/wd:Payment_Message_Data/wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Bank_Account_Reference/wd:ID[@wd:type eq 'Bank_Account_ID']"/>
    <xsl:variable name="MajorOfficeCode" select="$BankAccount => substring(3,2)"/>

    <!-- This logic stops working because functional logic did change  -->
    <xsl:variable name="MajorOfficeName" select="Results/wd:Report_Data/wd:Report_Entry[wd:Code eq $MajorOfficeCode]/wd:Region/@wd:Descriptor"/>
    
    <xsl:variable name="Website" select="Results/wd:Attributes/wd:Integration_Attribute_Data[wd:Integration_Attribute_Name eq 'Website']/wd:Integration_Attribute_Value_Data/wd:Text"/>
    <xsl:variable name="PhoneNumber" select="Results/wd:Attributes/wd:Integration_Attribute_Data[wd:Integration_Attribute_Name eq 'Phone Number']/wd:Integration_Attribute_Value_Data/wd:Text"/>
    <xsl:variable name="Facsimile" select="Results/wd:Attributes/wd:Integration_Attribute_Data[wd:Integration_Attribute_Name eq 'Facsimile']/wd:Integration_Attribute_Value_Data/wd:Text"/>
    
    
    <xsl:variable name="SettlementRun">NO DATA</xsl:variable>
    <xsl:variable name="SettlementRunCreationDate">NO DATA</xsl:variable>
    <xsl:variable name="SettlementRunDate">NO DATA</xsl:variable>
    <xsl:variable name="BankAddress"/>
    
    <xsl:variable name="FormatNumber">###,###.00</xsl:variable>
    
    <xsl:template match="/env:Envelope/env:Body/wd:Get_Payment_Messages_Response">
        <xsl:apply-templates select="wd:Response_Data/wd:Payment_Message"/>
    </xsl:template>
    
    <xsl:template match="wd:Response_Data/wd:Payment_Message">
        <wd:Report_Data>
            <wd:Report_Entry>
                
                <wd:Settlement_Payment_Message_ID>
                    <xsl:value-of
                        select="wd:Payment_Message_Reference/wd:ID[@wd:type = 'Payment_Message_ID']"/>
                </wd:Settlement_Payment_Message_ID>
                <SettlementRunCreationDate>
                    <xsl:value-of select="$SettlementRunCreationDate"/>
                </SettlementRunCreationDate>
                <wd:Settlement_Total_Amount>
                    <xsl:value-of select="format-number(sum(wd:Payment_Message_Data/wd:Payment_Message_Group_Data/wd:Payment_Data/wd:Payment_Amount), $FormatNumber)"/>
                </wd:Settlement_Total_Amount>
                
                <xsl:apply-templates select="wd:Payment_Message_Data"/>
                
            </wd:Report_Entry>
        </wd:Report_Data>
    </xsl:template>
    
    <xsl:template match="wd:Payment_Message_Data">
        <wd:Company>
            <xsl:value-of
                select="distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Contact_Data/wd:Organization_Name)"
            />
        </wd:Company>
        <wd:Company_Address>
            <xsl:value-of
                select="distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Contact_Data/wd:Address_Information_Data/@wd:Formatted_Address)"
            />
        </wd:Company_Address>
        <wd:Company_Phone>
            <xsl:value-of select="$PhoneNumber"/>
        </wd:Company_Phone>
        <wd:Company_Fax>
            <xsl:value-of select="$PhoneNumber"/>
        </wd:Company_Fax>
        <wd:Company_Webpage>
            <xsl:value-of select="$Website"/>
        </wd:Company_Webpage>
        <wd:Company_Headquarter>
            <xsl:value-of select="$MajorOfficeName"/>
        </wd:Company_Headquarter>
        <wd:Settlement_Run_Number>
            <xsl:value-of
                select="distinct-values(wd:Payment_Message_Group_Data/wd:Payment_Data/wd:Settlement_Run_Reference/wd:ID[@wd:type eq 'WID'])"
            />
        </wd:Settlement_Run_Number>
        <wd:Settlement_Run_Date>
            <xsl:value-of select="wd:Create_Date"/>
        </wd:Settlement_Run_Date>
        <wd:Bank_From>
            <xsl:value-of
                select="distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Bank_Account_Reference/wd:ID[@wd:type eq 'Bank_Account_ID'])"
            />
        </wd:Bank_From>
        <wd:Bank_Payment_Emal>paymentmail.com</wd:Bank_Payment_Emal>
        <Bank_Number>
            <xsl:value-of
                select="distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Account_Number)"
            />
        </Bank_Number>
        <wd:Bank_Name>
            <xsl:value-of
                select="normalize-space(distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Financial_Institution_Name))"
            />
        </wd:Bank_Name>
        
        <wd:Bank_Account_Details>
            <xsl:value-of
                select="distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Bank_Identification_Code)"
            />
        </wd:Bank_Account_Details>
        
        <wd:Bank_Address_Line1>
            <xsl:value-of select="$BankAddress"/>
        </wd:Bank_Address_Line1>
        <wd:Bank_Address_Line2>
            <xsl:value-of select="$BankAddress"/>
        </wd:Bank_Address_Line2>
        <wd:Bank_Address_Line3>
            <xsl:value-of select="$BankAddress"/>
        </wd:Bank_Address_Line3>
        
        <wd:Settlement_Run_Currency>
            <xsl:value-of
                select="distinct-values(wd:Payment_Message_Group_Data/wd:Currency_Reference/wd:ID[@wd:type eq 'Currency_ID'])"
            />
        </wd:Settlement_Run_Currency>
        
        <xsl:apply-templates select="wd:Payment_Message_Group_Data/wd:Payment_Data"/>
    </xsl:template>
    
    <xsl:template match="wd:Payment_Message_Group_Data/wd:Payment_Data">
        <xsl:variable name="Currency" select="wd:Currency_Reference/wd:ID[@wd:type eq 'Currency_ID']"/>
        
        <wd:Payments_group>
            <wd:Payment_Supplier_Name>
                <xsl:value-of select="wd:Receiving_Party_Contact_Data/wd:Payee_Name"/>
            </wd:Payment_Supplier_Name>
            <PayeeID>
                <xsl:value-of select="wd:Receiving_Party_Contact_Data/wd:Payee_ID"/>
            </PayeeID>
            <wd:Payment_Supplier_Full_Address>
                <xsl:value-of
                    select="wd:Receiving_Party_Contact_Data/wd:Address_Information_Data/@wd:Formatted_Address"
                    disable-output-escaping="yes"/>
            </wd:Payment_Supplier_Full_Address>
            <wd:Payment_Supplier_Bank_Name>
                <xsl:value-of select="wd:Receiving_Party_Bank_Data/wd:Bank_Name"/>
            </wd:Payment_Supplier_Bank_Name>
            <wd:Payment_Supplier_Bank_Account>
                <xsl:value-of select="wd:Receiving_Party_Bank_Data/wd:Account_Number"/>
            </wd:Payment_Supplier_Bank_Account>
            <wd:Payment_Supplier_BIC>
                <xsl:value-of select="wd:Receiving_Party_Bank_Data/wd:BIC"/>
            </wd:Payment_Supplier_BIC>
            <wd:Payment_Supplier_IBAN>
                <xsl:value-of select="wd:Receiving_Party_Bank_Data/wd:IBAN"/>
            </wd:Payment_Supplier_IBAN>
            <wd:Payment_Message_ID>
                <xsl:value-of select="wd:Payment_Reference_Number"/>
            </wd:Payment_Message_ID>
            <DocumentDate>
                <xsl:value-of select="wd:Payment_Accounting_Date"/>
            </DocumentDate>
            <wd:Payment_Amount>
                <xsl:value-of select="format-number(wd:Payment_Amount, $FormatNumber)"/>
            </wd:Payment_Amount>
            <wd:Payment_Currency>
                <xsl:value-of select="$Currency"
                />
            </wd:Payment_Currency>
            <wd:Payment_Reason>
                <xsl:value-of select="wd:Payment_Memo"/>
                
                <xsl:apply-templates select="wd:Remittance_Data/wd:Document_Remittance_Data">
                    <xsl:with-param name="Currency" select="$Currency"/>
                </xsl:apply-templates>
            </wd:Payment_Reason>
        </wd:Payments_group>
    </xsl:template>
    
    <xsl:template match="wd:Remittance_Data/wd:Document_Remittance_Data">
        <xsl:param name="Currency"></xsl:param>
        
        <xsl:variable name="RemittanceText" select="concat(
            wd:Document_Type
            , ': '
            , wd:Document_Reference
            , ' - '
            , $Currency
            , ' '
            , format-number(wd:Amount_Paid, $FormatNumber)
            )"/>
        <xsl:if test="$RemittanceText">
            <xsl:text>&#xa;</xsl:text>
            
            <xsl:value-of select="$RemittanceText"/>
        </xsl:if>
    </xsl:template>
    
</xsl:stylesheet>
