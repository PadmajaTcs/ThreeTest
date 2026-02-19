<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:wd="urn:com.workday.report/INT326_Extract_Deferred_Revenue_Balance_from_Journals"
    xmlns:jo="urn:com.workday/JournalConnector" exclude-result-prefixes="xs math" version="3.0">
    <xsl:output method="xml" indent="yes"/>
    <xsl:mode on-no-match="shallow-copy"/>

    <xsl:param name="pJournalSource"/>
    <xsl:param name="pLedgerAccountCurrentDeferred"/>
    <xsl:param name="pLedgerAccountLTDeferred"/>
    <xsl:param name="pLedgerAccountCurrentUnbilled"/>
    <xsl:param name="pLedgerAccountLTUnbilled"/>
    <xsl:param name="pLedgerAccountCurrentDeferredNew"/>
    <xsl:param name="pLedgerAccountLTDeferredNew"/>
    <xsl:param name="pLedgerAccountCurrentUnbilledNew"/>
    <xsl:param name="pLedgerAccountLTUnbilledNew"/>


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
            <jo:RoundLedgerAmounts>true</jo:RoundLedgerAmounts>
            <jo:CompanyReferenceID jo:type="WID">
                <xsl:value-of select="wd:Company/wd:ID[@wd:type = 'WID']"/>
            </jo:CompanyReferenceID>
            <jo:Currency>
                <xsl:value-of select="wd:Company_Base_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
            </jo:Currency>
            <jo:LedgerType>
                <xsl:value-of select="wd:Ledger_Type/wd:ID[@wd:type = 'Ledger_Type_ID']"/>
            </jo:LedgerType>
            <jo:AccountingDate>
                <xsl:value-of select="wd:Accounting_Date"/>
            </jo:AccountingDate>
            <jo:JournalSource>
                <xsl:value-of select="$pJournalSource"/>
            </jo:JournalSource>
            <jo:BalancingWorktagReferenceID jo:type="Region_Reference_ID">
                <xsl:value-of select="wd:Balancing_Worktag_Ref_ID"/>
            </jo:BalancingWorktagReferenceID>
            <jo:JournalEntryMemo>
                <xsl:value-of select="wd:Journal_Entry_Memo"/>
            </jo:JournalEntryMemo>
            <xsl:call-template name="Debit_Lines"/>
            <xsl:call-template name="Credit_Lines"/>
        </jo:AccountingJournalData>
    </xsl:template>

    <xsl:template name="Debit_Lines">
        <!--Non-Current Defered Revenue-->
        <xsl:if test="wd:Non_Current_Deffered_Revenue_VC_Transaction_curr != 0">

            <jo:JournalEntryLineReplacementData>

                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountLTDeferred"/>
                </jo:LedgerAccountReferenceID>
                <jo:DebitAmount>
                    <xsl:value-of select="wd:Non_Current_Deffered_Revenue_VC_Transaction_curr"/>
                </jo:DebitAmount>
                <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <jo:LedgerDebitAmount>
                    <xsl:value-of select="wd:Non_Current_Deffered_Revenue_VC_Base_curr"/>
                </jo:LedgerDebitAmount>
                <jo:Memo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:BudgetDate>
                    <xsl:value-of select="current-date()"/>
                </jo:BudgetDate>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Cost_Center/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
                <!--            <jo:WorktagsReferenceID jo:type="Grant_ID">
                <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
            </jo:WorktagsReferenceID>-->
                <xsl:apply-templates select="wd:Worktags_for_Deferred_Revenue"/>

            </jo:JournalEntryLineReplacementData>
        </xsl:if>

        <!--Existing Current Defered Revenue-->
        <xsl:if test="wd:Existing_Current_Deffered_Revenue_VC_Transaction_Curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountCurrentDeferred"/>
                </jo:LedgerAccountReferenceID>
                <jo:DebitAmount>
                    <xsl:value-of select="wd:Existing_Current_Deffered_Revenue_VC_Transaction_Curr"
                    />
                </jo:DebitAmount>
                <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <jo:LedgerDebitAmount>
                    <xsl:value-of select="wd:Existing_Current_Deffered_Revenue_VC_Base_curr"/>
                </jo:LedgerDebitAmount>
                <jo:Memo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:BudgetDate>
                    <xsl:value-of select="current-date()"/>
                </jo:BudgetDate>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Cost_Center/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
                <!--            <jo:WorktagsReferenceID jo:type="Grant_ID">
                <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
            </jo:WorktagsReferenceID>-->
                <xsl:apply-templates select="wd:Worktags_for_Deferred_Revenue"/>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

        <!--New Non-Current Unbilled Revenue-->
        <xsl:if test="wd:NEW_Non_Current_UnBilled_VC_Transaction_curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountLTUnbilledNew"/>
                </jo:LedgerAccountReferenceID>
                <jo:DebitAmount>
                    <xsl:value-of select="wd:NEW_Non_Current_UnBilled_VC_Transaction_curr"/>
                </jo:DebitAmount>
                <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <jo:LedgerDebitAmount>
                    <xsl:value-of select="wd:NEW_Non_Current_UnBilled_VC_Base_curr"/>
                </jo:LedgerDebitAmount>
                <jo:Memo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:BudgetDate>
                    <xsl:value-of select="current-date()"/>
                </jo:BudgetDate>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Fund_ID">
                    <xsl:value-of select="wd:Unbilled_Revenue_Fund/wd:ID[@wd:type = 'Fund_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Cost_Center/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Region/wd:ID[@wd:type = 'Region_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

        <!--New Current Unbilled Revenue-->
        <xsl:if test="wd:New_Current_UnBilled_VC_Transaction_Curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountCurrentUnbilledNew"/>
                </jo:LedgerAccountReferenceID>
                <jo:DebitAmount>
                    <xsl:value-of select="wd:New_Current_UnBilled_VC_Transaction_Curr"/>
                </jo:DebitAmount>
                <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <jo:LedgerDebitAmount>
                    <xsl:value-of select="wd:New_Current_UnBilled_VC_Base_Curr"/>
                </jo:LedgerDebitAmount>
                <jo:Memo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <!--TBD: Integration Attribute/LP-->
                <jo:BudgetDate>
                    <xsl:value-of select="current-date()"/>
                </jo:BudgetDate>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Fund_ID">
                    <xsl:value-of select="wd:Unbilled_Revenue_Fund/wd:ID[@wd:type = 'Fund_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Cost_Center/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Region/wd:ID[@wd:type = 'Region_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

    </xsl:template>

    <xsl:template name="Credit_Lines">

        <!--New Non-Current Deferred Revenue-->
        <xsl:if test="wd:NEW_Non_Current_VC_Transaction_curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountLTDeferredNew"/>
                </jo:LedgerAccountReferenceID>
                <jo:CreditAmount>
                    <xsl:value-of select="wd:NEW_Non_Current_VC_Transaction_curr"/>
                </jo:CreditAmount>
                <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <jo:LedgerCreditAmount>
                    <xsl:value-of select="wd:NEW_Non_Current_VC_Base_curr"/>
                </jo:LedgerCreditAmount>
                <jo:Memo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:BudgetDate>
                    <xsl:value-of select="current-date()"/>
                </jo:BudgetDate>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Cost_Center/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
                <!--            <jo:WorktagsReferenceID jo:type="Grant_ID">
                <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
            </jo:WorktagsReferenceID>-->
                <xsl:apply-templates select="wd:Worktags_for_Deferred_Revenue"/>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

        <!--New Current Deferred Revenue-->
        <xsl:if test="wd:New_Current_Deffered_Revenue_VC_Transaction != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountCurrentDeferredNew"/>
                </jo:LedgerAccountReferenceID>
                <jo:CreditAmount>
                    <xsl:value-of select="wd:New_Current_Deffered_Revenue_VC_Transaction"/>
                </jo:CreditAmount>
                <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <jo:LedgerCreditAmount>
                    <xsl:value-of select="wd:New_Current_Deffered_Revenue_VC_Base_Curr"/>
                </jo:LedgerCreditAmount>
                <jo:Memo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:BudgetDate>
                    <xsl:value-of select="current-date()"/>
                </jo:BudgetDate>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Cost_Center/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
                <!--            <jo:WorktagsReferenceID jo:type="Grant_ID">
                <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
            </jo:WorktagsReferenceID>-->
                <xsl:apply-templates select="wd:Worktags_for_Deferred_Revenue"/>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

        <!--Non-Current Unbilled-->
        <xsl:if test="wd:Non_Current_UnBilled_VC_Transaction_curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountLTUnbilled"/>
                </jo:LedgerAccountReferenceID>
                <jo:CreditAmount>
                    <xsl:value-of select="wd:Non_Current_UnBilled_VC_Transaction_curr"/>
                </jo:CreditAmount>
                <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <jo:LedgerCreditAmount>
                    <xsl:value-of select="wd:Non_Current_UnBilled_VC_Base_curr"/>
                </jo:LedgerCreditAmount>
                <jo:Memo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:BudgetDate>
                    <xsl:value-of select="current-date()"/>
                </jo:BudgetDate>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Fund_ID">
                    <xsl:value-of select="wd:Unbilled_Revenue_Fund/wd:ID[@wd:type = 'Fund_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Cost_Center/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Region/wd:ID[@wd:type = 'Region_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>

        <!--Existing Current Unbilled-->
        <xsl:if test="wd:Existing_Current_UnBilled_VC_Transaction_Curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountCurrentUnbilled"/>
                </jo:LedgerAccountReferenceID>
                <jo:CreditAmount>
                    <xsl:value-of select="wd:Existing_Current_UnBilled_VC_Transaction_Curr"/>
                </jo:CreditAmount>
                <jo:Currency>
                    <xsl:value-of select="wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <jo:LedgerCreditAmount>
                    <xsl:value-of select="wd:Existing_Current_UnBilled_VC_Base_curr"/>
                </jo:LedgerCreditAmount>
                <jo:Memo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:BudgetDate>
                    <xsl:value-of select="current-date()"/>
                </jo:BudgetDate>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of
                        select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Fund_ID">
                    <xsl:value-of select="wd:Unbilled_Revenue_Fund/wd:ID[@wd:type = 'Fund_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Cost_Center_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Cost_Center/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of
                        select="wd:Unbilled_Revenue_Region/wd:ID[@wd:type = 'Region_Reference_ID']"
                    />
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