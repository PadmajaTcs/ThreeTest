<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:wd="urn:com.workday.report/INT284_Reduce_Deferred_Revenue_As_Invoiced"
    xmlns:jo="urn:com.workday/JournalConnector" exclude-result-prefixes="xs math" version="3.0">
    <xsl:output method="xml" indent="yes"/>
    <xsl:mode on-no-match="shallow-copy"/>

    <xsl:param name="p.JournalSource"/>
    <xsl:param name="p.deferred.rev.st"/>
    <xsl:param name="p.current.unbilled.ar"/>
    <xsl:param name="p.cost.center"/>
    <xsl:param name="p.fund"/>

    <xsl:template match="wd:Report_Data">
        <jo:JournalConnectorFileData>
            <xsl:apply-templates select="wd:Report_Entry"/>
        </jo:JournalConnectorFileData>
    </xsl:template>

    <xsl:template match="wd:Report_Entry">

        <jo:AccountingJournalData>
            <jo:BusinessProcessParameters>
                <jo:AutoComplete>true</jo:AutoComplete>
            </jo:BusinessProcessParameters>
            <jo:Submit>true</jo:Submit>
            <jo:RoundLedgerAmounts>false</jo:RoundLedgerAmounts>
            <jo:CompanyReferenceID jo:type="WID">
                <xsl:value-of select="wd:Company/wd:ID[@wd:type = 'WID']"/>
            </jo:CompanyReferenceID>
            <jo:Currency>
                <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
            </jo:Currency>
            <jo:LedgerType>
                <xsl:value-of select="wd:Ledger_Type"/>
            </jo:LedgerType>
            <jo:AccountingDate>
                <xsl:value-of select="substring(wd:Accounting_Date, 1, 10)"/>
            </jo:AccountingDate>
            <jo:JournalSource>
                <xsl:value-of select="$p.JournalSource"/>
            </jo:JournalSource>
            <jo:JournalEntryMemo>
                <xsl:value-of
                    select="concat('Reduction of deferred revenue for ', wd:Customer_Invoice_Document_group/wd:Invoice_Number)"
                />
            </jo:JournalEntryMemo>
            <jo:ControlTotalAmount>
                <xsl:value-of select="wd:Customer_Invoice_Document_group/wd:Total_Invoice_Amount"/>
            </jo:ControlTotalAmount>

            <xsl:call-template name="Debit_Lines"/>
            <xsl:call-template name="Credit_Lines"/>
        </jo:AccountingJournalData>

    </xsl:template>

    <xsl:template name="Debit_Lines">

        <!-- Customer Invoice -->

        <xsl:if test="wd:Customer_Invoice_Document_group/wd:Is_Adjustment = '0'">

            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$p.deferred.rev.st"/>
                </jo:LedgerAccountReferenceID>
                <jo:DebitAmount>
                    <xsl:value-of select="wd:Amount_in_Transaction_currency"/>
                </jo:DebitAmount>
                <!-- <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency> -->
                <jo:LedgerDebitAmount>
                    <xsl:value-of select="wd:Amount_in_Transaction_currency"/>
                </jo:LedgerDebitAmount>
                <jo:Memo>
                    <xsl:value-of
                        select="concat('Invoice ID: ', wd:Customer_Invoice_Document_group/wd:Invoice_Number,' ','Invoice line number: ', wd:referenceID)"
                    />
                </jo:Memo>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of select="$p.cost.center"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Fund_ID">
                    <xsl:value-of select="$p.fund"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of select="wd:Region/wd:ID[@wd:type = 'Region_Reference_ID']"/>
                </jo:WorktagsReferenceID>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

        <!-- Customer Invoice Adjustment-->

        <xsl:if test="wd:Customer_Invoice_Document_group/wd:Is_Adjustment = '1'">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$p.current.unbilled.ar"/>
                </jo:LedgerAccountReferenceID>
                <jo:DebitAmount>
                    <xsl:value-of select="wd:Amount_in_Transaction_currency"/>
                </jo:DebitAmount>
                <!-- <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency> -->
                <jo:LedgerDebitAmount>
                    <xsl:value-of select="wd:Amount_in_Transaction_currency"/>
                </jo:LedgerDebitAmount>
                <jo:Memo>
                    <xsl:value-of
                        select="concat('Invoice ID: ', wd:Customer_Invoice_Document_group/wd:Invoice_Number,' ','Invoice line number: ', wd:referenceID)"
                    />
                </jo:Memo>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of select="$p.cost.center"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of select="wd:Region/wd:ID[@wd:type = 'Region_Reference_ID']"/>
                </jo:WorktagsReferenceID>
                <!-- <xsl:apply-templates select="wd:Worktags_for_Deferred_Revenue"/> -->
            </jo:JournalEntryLineReplacementData>
        </xsl:if>
    </xsl:template>

    <xsl:template name="Credit_Lines">

        <!--Customer Invoice-->

        <xsl:if test="wd:Customer_Invoice_Document_group/wd:Is_Adjustment = '0'">

            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$p.current.unbilled.ar"/>
                </jo:LedgerAccountReferenceID>
                <jo:CreditAmount>
                    <xsl:value-of select="wd:Amount_in_Transaction_currency"/>
                </jo:CreditAmount>
                <!-- <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency> -->
                <jo:LedgerCreditAmount>
                    <xsl:value-of select="wd:Amount_in_Transaction_currency"/>
                </jo:LedgerCreditAmount>
                <jo:Memo>
                    <xsl:value-of
                        select="concat('Invoice ID: ', wd:Customer_Invoice_Document_group/wd:Invoice_Number,' ','Invoice line number: ', wd:referenceID)"
                    />
                </jo:Memo>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="$p.cost.center"
                    />
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of select="wd:Region/wd:ID[@wd:type = 'Region_Reference_ID']"/>
                </jo:WorktagsReferenceID>
                <!-- <xsl:apply-templates select="wd:Worktags_for_Deferred_Revenue"/> -->
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

        <!--Customer Invoice Adjustment-->

        <xsl:if test="wd:Customer_Invoice_Document_group/wd:Is_Adjustment = '1'">

            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$p.deferred.rev.st"/>
                </jo:LedgerAccountReferenceID>
                <jo:CreditAmount>
                    <xsl:value-of select="wd:Amount_in_Transaction_currency"/>
                </jo:CreditAmount>
                <!-- <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency> -->
                <jo:LedgerCreditAmount>
                    <xsl:value-of select="wd:Amount_in_Transaction_currency"/>
                </jo:LedgerCreditAmount>
                <jo:Memo>
                    <xsl:value-of
                        select="concat('Invoice ID: ', wd:Customer_Invoice_Document_group/wd:Invoice_Number,' ', 'Invoice line number: ', wd:referenceID)"
                    />
                </jo:Memo>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="$p.cost.center"
                    />
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of select="wd:Region/wd:ID[@wd:type = 'Region_Reference_ID']"/>
                </jo:WorktagsReferenceID>
                
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

    </xsl:template>

    <xsl:template match="wd:Worktags_for_Deferred_Revenue">
        <jo:WorktagsReferenceID jo:type="WID">
            <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
        </jo:WorktagsReferenceID>
    </xsl:template>
</xsl:stylesheet>
