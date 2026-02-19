<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" version="2.0"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:dv="urn:com.workday/dart/hcm/validation/msg"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="wd">



    <xsl:variable name="quote">
        <xsl:text>'</xsl:text>
    </xsl:variable>
    <xsl:variable name="doublequote">
        <xsl:text>"</xsl:text>
    </xsl:variable>
    <xsl:variable name="NEWLINE" select="'&#xA;'"/>

    <xsl:param name="p.SpendAuth.scope" as="xs:boolean"/>


    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="/">
        <note>

            <xsl:if test="$p.SpendAuth.scope">
                <xsl:if
                    test="not(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data/wd:Spend_Authorizations_Sequence_Generator_Reference)">

                    <xsl:variable name="wid"> </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Spend Authorizations are in scope but Sequence Generator is not assigned on Tenant Setup - Financials.</xsl:text>
                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0034', $detailsMessage, $widString)"/>
                </xsl:if>
            </xsl:if>





            <xsl:if
                test="not(/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data/wd:Expense_Reports_Sequence_Generator_Reference)">

                <xsl:variable name="wid"> </xsl:variable>
                <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                <xsl:variable name="detailsMessage">
                    <xsl:text>Expense Report Sequence Generator is not assigned on Tenant Setup - Financials or at the Company Level.</xsl:text>
                </xsl:variable>

                <xsl:copy-of select="wd:addNode('EX-0035', $detailsMessage, '')"/>
            </xsl:if>
            
            
             <!-- EX-0055 -->
			<xsl:for-each select="/root/wd:Response_Data/wd:Account_Posting_Rule_Set/wd:Account_Posting_Rule_Set_Data/wd:Account_Posting_Rule_Data">
                <xsl:variable name="APR_Name">
                    <xsl:value-of select="../../wd:Account_Posting_Rule_Set_Reference/@wd:Descriptor"/>
                </xsl:variable>
                <xsl:variable name="wid">
                    <xsl:value-of select="../../wd:Account_Posting_Rule_Set_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
            
            	<xsl:if test="wd:Posting_Rule_Type_Reference[wd:ID[@wd:type='Account_Posting_Rule_Type_ID'] = 'SPEND']">
            	
                    <xsl:if test="wd:Default_Ledger_Account_Reference">
                        
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of
                                select="concat('Spend Account Posting Rule in the ', $doublequote, $APR_Name, $doublequote, ' is configured with a default account.')"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('EX-0055', $detailsMessage, $widString)"/>
                    </xsl:if>
                </xsl:if>
            </xsl:for-each>
            

            <xsl:for-each
                select="/root/wd:Response_Data/wd:Account_Posting_Rule_Set/wd:Account_Posting_Rule_Set_Data/wd:Account_Posting_Rule_Data[wd:Posting_Rule_Type_Reference/@wd:Descriptor = 'Expenses Payable']">
                <xsl:if test="not(wd:Default_Ledger_Account_Reference) and not(wd:Posting_Rule_Condition_Reference_Data)">

                    <xsl:variable name="wid" select="../../wd:Account_Posting_Rule_Set_Reference/wd:ID[@wd:type='WID']"/>
                    <xsl:variable name="widString" select="concat('APR Set WID: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        <xsl:text>Account Posting Rule for Expenses Payable is not configured. Configuration of this Account Posting Rule is required to identify the payables account to record expense payments due.</xsl:text>
                    </xsl:variable>

                    <xsl:copy-of select="wd:addNode('EX-0044', $detailsMessage, $widString)"/>
                </xsl:if>
            </xsl:for-each>

            <xsl:if test="/root/wd:Response_Data/wd:Tenant_Setup_Financials/wd:Tenant_Setup_Financials_Data/wd:Enable_Cash_Advances = 1">
                <xsl:for-each
                    select="/root/wd:Response_Data/wd:Account_Posting_Rule_Set/wd:Account_Posting_Rule_Set_Data/wd:Account_Posting_Rule_Data[wd:Posting_Rule_Type_Reference/@wd:Descriptor = 'Expenses Advance']">
                    <xsl:if test="not(wd:Default_Ledger_Account_Reference) and not(wd:Posting_Rule_Condition_Reference_Data)">

                        <xsl:variable name="wid" select="../../wd:Account_Posting_Rule_Set_Reference/wd:ID[@wd:type='WID']"/>
                        <xsl:variable name="widString" select="concat('APR Set WID: ', $wid)"/>
                        <xsl:variable name="detailsMessage">
                            <xsl:text>Cash Advance is enabled but Account Posting Rule for Expense Advance is not configured.</xsl:text>
                        </xsl:variable>

                        <xsl:copy-of select="wd:addNode('EX-0045', $detailsMessage, $widString)"/>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
            
            <xsl:variable name="PayablesDefaultAccount">
                <xsl:value-of select="/root/wd:Response_Data/wd:Account_Posting_Rule_Set/wd:Account_Posting_Rule_Set_Data/wd:Account_Posting_Rule_Data[wd:Posting_Rule_Type_Reference/wd:ID[@wd:type='Account_Posting_Rule_Type_ID']='PAYABLES']/wd:Default_Ledger_Account_Reference/wd:ID[@wd:type='WID']"/>
            </xsl:variable>

            <xsl:variable name="ExpensesPayablesDefaultAccount">
                <xsl:value-of select="/root/wd:Response_Data/wd:Account_Posting_Rule_Set/wd:Account_Posting_Rule_Set_Data/wd:Account_Posting_Rule_Data[wd:Posting_Rule_Type_Reference/wd:ID[@wd:type='Account_Posting_Rule_Type_ID']='EXPENSES_PAYABLE']/wd:Default_Ledger_Account_Reference/wd:ID[@wd:type='WID']"/>
            </xsl:variable>
            
            <xsl:if test="$PayablesDefaultAccount=$ExpensesPayablesDefaultAccount">

                        <xsl:variable name="GLAccount">
                            <xsl:value-of select="/root/wd:Response_Data/wd:Account_Posting_Rule_Set/wd:Account_Posting_Rule_Set_Data/wd:Account_Posting_Rule_Data[wd:Posting_Rule_Type_Reference/wd:ID[@wd:type='Account_Posting_Rule_Type_ID']='EXPENSES_PAYABLE']/wd:Default_Ledger_Account_Reference/@wd:Descriptor"/>
                            
                        </xsl:variable>
                        <xsl:variable name="wid">
                            <xsl:value-of select="$PayablesDefaultAccount"/>
                        </xsl:variable>
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                        <xsl:variable name="detailsMessage">
                            <xsl:value-of select="concat('The same Default General Ledger Account ',$doublequote,$GLAccount,$doublequote, ' is used to record both Expenses Payable and Payables. Using the same GL account will impact the usability of reports ',$doublequote,'Expense Payables to Worker Expense Balances Reconciliation',$doublequote, ' and ',$doublequote, 'Payables to Supplier Balances Reconciliation',$doublequote,'.')"/>
                        </xsl:variable>
                        <xsl:copy-of select="wd:addNode('EX-0050', $detailsMessage, $widString)"/>
            </xsl:if>
        </note>
    </xsl:template>

    <xsl:function name="wd:doubleQuote">
        <xsl:param name="input"/>
        <xsl:choose>
            <xsl:when test="contains($input, ',')">
                <xsl:value-of select="concat($doublequote, replace($input, $doublequote, $quote), $doublequote)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$input"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

    <!-- <xsl:variable name="ValidationMessages"
        select="document('sample_validation.xml')//Validation_Messages"/> -->
    <xsl:variable name="ValidationMessages" select="document('mctx:vars/ValidationMessages')//Validation_Messages"/>
    <xsl:function name="wd:addNode">
        <xsl:param name="ValidationCode"/>
        <xsl:param name="MessageDetails"/>
        <xsl:param name="WIDString"/>
        <xsl:variable name="ThisValidationMessage" select="$ValidationMessages/node[code = $ValidationCode]"/>
        <xsl:variable name="NodeOutput">
            <node>
                <xsl:copy-of select="$ThisValidationMessage/code"/>
                <xsl:copy-of select="$ThisValidationMessage/name"/>
                <xsl:copy-of select="$ThisValidationMessage/subcat"/>
                <xsl:copy-of select="$ThisValidationMessage/severity"/>
                <xsl:copy-of select="$ThisValidationMessage/message"/>
                <details>
                    <xsl:value-of select="wd:doubleQuote($MessageDetails)"/>
                </details>
                <wid>
                    <xsl:value-of select="$WIDString"/>
                </wid>
            </node>
        </xsl:variable>
        <xsl:copy-of select="$NodeOutput"/>
    </xsl:function>
</xsl:stylesheet>
