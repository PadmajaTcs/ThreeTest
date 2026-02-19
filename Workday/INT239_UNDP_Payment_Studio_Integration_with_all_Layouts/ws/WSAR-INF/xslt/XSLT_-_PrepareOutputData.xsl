<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" expand-text="yes" version="3.0">

    <xsl:mode on-no-match="shallow-skip"/>

    <xsl:output indent="yes"/>

    <xsl:variable name="PaymentCategories" select="Results/wd:Report_Data/wd:Report_Entry/wd:Payment_Categories/@wd:Descriptor"/>

    <xsl:variable name="SettlementRun">NO DATA</xsl:variable>
    <xsl:variable name="SettlementRunCreationDate">NO DATA</xsl:variable>
    <xsl:variable name="SettlementRunDate">NO DATA</xsl:variable>
    <xsl:variable name="BankAddress"/>

    <xsl:variable name="FormatNumber">###,###.00</xsl:variable>

    <xsl:key name="CompanyMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Company']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>
    <xsl:key name="CompanyAddressMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Company Address']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>
    <xsl:key name="PhoneNumberMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Phone Number']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>
    <xsl:key name="FacsimileMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Facsimile']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>
    <xsl:key name="WebsiteMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Website']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>

    <xsl:key name="FromMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'From']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>
    <xsl:key name="AuthorizingAgencyMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Authorizing Agency']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>
    <xsl:key name="OriginatorMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Originator']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>
    <xsl:key name="DonorCodeMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Donor Code']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>

    <xsl:key name="LogoMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Logo']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>

    <xsl:key name="CountryMap" match="Results/root/row" use="COUNTRY_CODE"/>


    <xsl:template match="wd:Response_Data/wd:Payment_Message">
        <wd:Report_Data>
            <wd:Report_Entry>

                <wd:Settlement_Payment_Message_ID>
                    <xsl:value-of select="wd:Payment_Message_Reference/wd:ID[@wd:type = 'Payment_Message_ID']"/>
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
        <xsl:variable name="PaymentType" select="wd:Payment_Message_Group_Data/wd:Payment_Type_Reference/wd:ID[@wd:type = 'Payment_Type_ID']"/>

        <wd:Company>{key('CompanyMap', $PaymentType)}</wd:Company>
        <wd:Company_Address>{key('CompanyAddressMap', $PaymentType)}</wd:Company_Address>
        <wd:Company_Phone>{key('PhoneNumberMap', $PaymentType)}</wd:Company_Phone>
        <wd:Company_Fax>{key('FacsimileMap', $PaymentType)}</wd:Company_Fax>
        <wd:Company_Webpage>{key('WebsiteMap', $PaymentType)}</wd:Company_Webpage>

        <wd:Settlement_Run_Number>
            <xsl:value-of select="distinct-values(wd:Payment_Message_Group_Data/wd:Payment_Data/wd:Settlement_Run_Reference/wd:ID[@wd:type eq 'WID'])"/>
        </wd:Settlement_Run_Number>
        <wd:Settlement_Run_Date>
            <xsl:value-of select="wd:Create_Date"/>
        </wd:Settlement_Run_Date>
        <wd:Bank_From>
            <xsl:value-of select="distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Bank_Account_Reference/wd:ID[@wd:type eq 'Bank_Account_ID'])"/>
        </wd:Bank_From>
        <wd:Bank_Payment_Emal>paymentmail.com</wd:Bank_Payment_Emal>
        <wd:BankNumber>
            <xsl:value-of select="distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Account_Number)"/>
        </wd:BankNumber>
        <wd:Bank_Name>
            <xsl:value-of select="normalize-space(distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Financial_Institution_Name))"/>
        </wd:Bank_Name>

        <wd:Bank_Account_Details>
            <xsl:value-of select="distinct-values(wd:Payment_Message_Group_Data/wd:Originating_Bank_Data/wd:Bank_Identification_Code)"/>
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
            <xsl:value-of select="distinct-values(wd:Payment_Message_Group_Data/wd:Currency_Reference/wd:ID[@wd:type eq 'Currency_ID'])"/>
        </wd:Settlement_Run_Currency>

        <xsl:apply-templates select="wd:Payment_Message_Group_Data/wd:Payment_Data">
            <xsl:with-param name="PaymentType" select="$PaymentType" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>

    <xsl:template match="wd:Payment_Message_Group_Data/wd:Payment_Data">
        <xsl:param name="PaymentType" tunnel="yes"/>

        <xsl:variable name="Currency" select="wd:Currency_Reference/wd:ID[@wd:type eq 'Currency_ID']"/>
        <xsl:variable name="ReceivingCountryAlpha2" select="wd:Receiving_Party_Bank_Data/wd:Country_Reference/wd:ID[@wd:type eq 'ISO_3166-1_Alpha-2_Code']"/>
        <xsl:variable name="Company" select="wd:Company_Reference/wd:ID[@wd:type = 'Organization_Reference_ID']"/>

        <wd:Payments_group>

            <xsl:variable name="ReceivingCountry" select="key('CountryMap', $ReceivingCountryAlpha2)"/>

            <wd:UNDP_Logo>{key('LogoMap', $PaymentType)}</wd:UNDP_Logo>

            <wd:UNDP_To>{concat( $ReceivingCountry/NAME, '&#xa;', $ReceivingCountry/ADDRESS_LINE1, '&#xa;', $ReceivingCountry/ADDRESS_LINE2, '&#xa;', $ReceivingCountry/ADDRESS_LINE3, '&#xa;',
                $ReceivingCountry/CITY, '&#xa;', $ReceivingCountry/COUNTRY_NAME, '&#xa;', $ReceivingCountry/ZIP )}</wd:UNDP_To>

            <wd:UNDP_From>{key('FromMap', $PaymentType)}</wd:UNDP_From>
            <wd:UNDP_Fax>{$ReceivingCountry/FAX}</wd:UNDP_Fax>
            <wd:UNDP_Phone>{$ReceivingCountry/FAX}</wd:UNDP_Phone>
            <wd:UNDP_Email>{$ReceivingCountry/EMAIL_ADDRESS}</wd:UNDP_Email>
            <wd:UNDP_Authorizing_Agency>{key('AuthorizingAgencyMap', $PaymentType)}</wd:UNDP_Authorizing_Agency>
            <wd:UNDP_Originator>{key('OriginatorMap', $PaymentType)}</wd:UNDP_Originator>
            <wd:UNDP_Donor_Code>{key('DonorCodeMap', $PaymentType)}</wd:UNDP_Donor_Code>
            <wd:UNDP_Service_Instructions>
                <xsl:choose>
                    <xsl:when test="$PaymentCategories = ('Payroll Off-Cycle Payment', 'Payroll On-Cycle Payment', 'Pay Group Exceptions', 'Pay Group')">
                        <xsl:text>Payroll</xsl:text>
                        <xsl:value-of select="wd:Payment_Memo"/>

                        <xsl:apply-templates select="wd:Remittance_Data/wd:Document_Remittance_Data">
                            <xsl:with-param name="Currency" select="$Currency"/>
                        </xsl:apply-templates>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="wd:Payment_Memo"/>

                        <xsl:apply-templates select="wd:Remittance_Data/wd:Document_Remittance_Data">
                            <xsl:with-param name="Currency" select="$Currency"/>
                        </xsl:apply-templates>
                    </xsl:otherwise>
                </xsl:choose>
            </wd:UNDP_Service_Instructions>

            <wd:Invoice_Number>
                <xsl:value-of select="wd:Remittance_Data/wd:Document_Remittance_Data/wd:Remittance_Data/wd:Document_Remittance_Data"/>
            </wd:Invoice_Number>
            <wd:Payment_Supplier_Name>
                <xsl:value-of select="wd:Receiving_Party_Contact_Data/wd:Payee_Name"/>
            </wd:Payment_Supplier_Name>
            <wd:PayeeID>
                <xsl:value-of select="wd:Receiving_Party_Contact_Data/wd:Payee_ID"/>
            </wd:PayeeID>
            <wd:Payment_Supplier_Full_Address>
                <xsl:value-of select="wd:Receiving_Party_Contact_Data/wd:Address_Information_Data/@wd:Formatted_Address" disable-output-escaping="yes"/>
            </wd:Payment_Supplier_Full_Address>
            <wd:Payment_Supplier_Email>
                <xsl:value-of select="wd:Receiving_Party_Contact_Data/wd:Email_Address_Data/wd:Email_Address"/>
            </wd:Payment_Supplier_Email>
            <wd:Payment_Supplier_Phone>
                <xsl:value-of select="ADD/Someting/Here"/>
            </wd:Payment_Supplier_Phone>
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
            <wd:DocumentDate>
                <xsl:value-of select="wd:Payment_Accounting_Date"/>
            </wd:DocumentDate>
            <wd:Payment_Amount>
                <xsl:value-of select="format-number(wd:Payment_Amount, $FormatNumber)"/>
            </wd:Payment_Amount>
            <wd:Payment_Amount_As_Text>
                <xsl:value-of select="wd:Amount_as_Text"/>
            </wd:Payment_Amount_As_Text>
            <wd:Payment_USD_Equivalent/>
            <wd:Payment_Currency>
                <xsl:value-of select="$Currency"/>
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
        <xsl:param name="Currency"/>

        <xsl:variable name="RemittanceText" select="
                concat(
                wd:Document_Type
                , ': '
                , wd:Document_Memo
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
