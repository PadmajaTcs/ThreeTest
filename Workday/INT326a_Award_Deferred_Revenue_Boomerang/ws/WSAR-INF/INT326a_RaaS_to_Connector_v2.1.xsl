<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:wd="urn:com.workday.report/INT326a_-_Report_for_Revenue_Recognition_from_Awards__For_the_Award_Event_"
    xmlns:jo="urn:com.workday/JournalConnector" exclude-result-prefixes="xs math" version="3.0">
    <xsl:output method="xml" indent="yes"/>
    <xsl:mode on-no-match="shallow-copy"/>

    <xsl:param name="pJournalSource"/>
    <xsl:param name="pLedgerAccountCurrentDeferred"/>
    <xsl:param name="pLedgerAccountLTDeferred"/>
    <xsl:param name="pLedgerAccountCurrentUnbilled"/>
    <xsl:param name="pLedgerAccountLTUnbilled"/>


    <xsl:template match="wd:Report_Data">
        <jo:JournalConnectorFileData>
            <xsl:apply-templates select="wd:Report_Entry"/>

        </jo:JournalConnectorFileData>
    </xsl:template>

    <xsl:template match="wd:Report_Entry">
       <!-- <xsl:if test="wd:Total_Unbilled_Deferred_Revenue_in_Transaction_Curr != 0">-->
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
                    <xsl:value-of
                        select="wd:Company_group/wd:Company_Currency/wd:ID[@wd:type = 'Currency_ID']"
                    />
                </jo:Currency>
                <jo:LedgerType>
                    <xsl:value-of select="wd:Company_group/wd:Ledger_Type"/>
                </jo:LedgerType>
                <jo:AccountingDate>
                    <xsl:value-of select="wd:Accounting_Date"/>
                </jo:AccountingDate>
                <jo:JournalSource>
                    <xsl:value-of select="$pJournalSource"/>
                </jo:JournalSource>
                <jo:JournalEntryMemo>
                    <xsl:value-of select="wd:Journal_Entry_Memo"/>
                </jo:JournalEntryMemo>
                <xsl:apply-templates select="wd:Award_Lines_group"/>
            </jo:AccountingJournalData>
        <!--</xsl:if>-->
    </xsl:template>

    <xsl:template match="wd:Award_Lines_group">
        <xsl:if
            test="not(.//wd:Long_Term_Deferred_Revenue_in_transaction_curr = 0 and .//wd:Short_Term_Deferred_Revenue_in_transaction_curr = 0)">
        <xsl:call-template name="Short_Term_Lines"/>
        <xsl:call-template name="Long_Term_Lines"/>
        </xsl:if>
    </xsl:template>
    
    <xsl:template name="Short_Term_Lines">
    <xsl:if test="wd:Short_Term_Deferred_Revenue_in_transaction_curr != 0">
        <jo:JournalEntryLineReplacementData>
            <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                jo:parentType="Account_Set_ID">
                <xsl:value-of select="$pLedgerAccountCurrentDeferred"/>
            </jo:LedgerAccountReferenceID>
            
            <xsl:choose>
                <xsl:when test="wd:Short_Term_Deferred_Revenue_in_transaction_curr > 0">
                    <jo:CreditAmount>
                        <xsl:value-of select="wd:Short_Term_Deferred_Revenue_in_transaction_curr"/>
                    </jo:CreditAmount>
                </xsl:when>
                <xsl:otherwise>
                    <jo:DebitAmount>
                        <xsl:value-of select="abs(wd:Short_Term_Deferred_Revenue_in_transaction_curr)"/>
                    </jo:DebitAmount>
                </xsl:otherwise>
            </xsl:choose>

            <jo:Currency>
                <xsl:value-of select="../wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
            </jo:Currency>
            
            <xsl:choose>
                <xsl:when test="wd:Curr_Def_Rev_Base_amount > 0">
                    <jo:LedgerCreditAmount>
                        <xsl:value-of select="wd:Curr_Def_Rev_Base_amount"/>
                    </jo:LedgerCreditAmount>
                </xsl:when>
                <xsl:otherwise>
                    <jo:LedgerDebitAmount>
                        <xsl:value-of select="abs(wd:Curr_Def_Rev_Base_amount)"/>
                    </jo:LedgerDebitAmount>
                </xsl:otherwise>
            </xsl:choose>
            
<!--            <jo:CurrencyRate>
                <xsl:value-of select="wd:Rate_Multiplier"/>
            </jo:CurrencyRate>-->
            <jo:Memo>
                <xsl:value-of select="../wd:Journal_Entry_Memo"/>
            </jo:Memo>
            <xsl:apply-templates select="wd:Other_Worktags2"/>
            <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                <xsl:value-of select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
            </jo:WorktagsReferenceID>
            <!--            <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>-->
            <jo:WorktagsReferenceID jo:type="WID">
                <xsl:value-of
                    select="../wd:Cost_Center_For_Unbilled_Revenue/wd:ID[@wd:type = 'WID']"/>
            </jo:WorktagsReferenceID>
        </jo:JournalEntryLineReplacementData>
        
    </xsl:if>
        <xsl:if
            test="wd:Short_Term_Deferred_Revenue_in_transaction_curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountCurrentUnbilled"/>
                </jo:LedgerAccountReferenceID>
                <xsl:choose>
                    <xsl:when test="wd:Short_Term_Deferred_Revenue_in_transaction_curr > 0">
                        <jo:DebitAmount>
                            <xsl:value-of select="wd:Short_Term_Deferred_Revenue_in_transaction_curr"/>
                        </jo:DebitAmount>
                    </xsl:when>
                    <xsl:otherwise>
                        <jo:CreditAmount>
                            <xsl:value-of select="abs(wd:Short_Term_Deferred_Revenue_in_transaction_curr)"/>
                        </jo:CreditAmount>
                    </xsl:otherwise>
                </xsl:choose>
                <jo:Currency>
                    <xsl:value-of select="../wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
<!--                <jo:CurrencyRate>
                    <xsl:value-of select="wd:Rate_Multiplier"/>
                </jo:CurrencyRate>-->
                <xsl:choose>
                    <xsl:when test="wd:Curr_Def_Rev_Base_amount > 0">
                        <jo:LedgerDebitAmount>
                            <xsl:value-of select="wd:Curr_Def_Rev_Base_amount"/>
                        </jo:LedgerDebitAmount>
                    </xsl:when>
                    <xsl:otherwise>
                        <jo:LedgerCreditAmount>
                            <xsl:value-of select="abs(wd:Curr_Def_Rev_Base_amount)"/>
                        </jo:LedgerCreditAmount>
                    </xsl:otherwise>
                </xsl:choose>
                <jo:Memo>
                    <xsl:value-of select="../wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <!--<xsl:apply-templates select="wd:Other_Worktags"/>-->
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of select="wd:Other_Worktags/wd:ID[@wd:type = 'Region_Reference_ID']"/>
                </jo:WorktagsReferenceID>
                <!-- Change requeste by Michelle in Mail from 03-Oct-2024 to not get the Fund from the hardoded value in the CR but from the Grant -->
                <!--                <jo:WorktagsReferenceID jo:type="WID">
                    <xsl:value-of select="../wd:Fund_For_Unbilled_Revenue/wd:ID[@wd:type = 'WID']"/>
                </jo:WorktagsReferenceID>-->
                <jo:WorktagsReferenceID jo:type="WID">
                    <xsl:value-of select="wd:Fund_For_Unbilled_Revenue/wd:ID[@wd:type = 'WID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="WID">
                    <xsl:value-of
                        select="../wd:Cost_Center_For_Unbilled_Revenue/wd:ID[@wd:type = 'WID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Organization_Reference_ID">
                    <xsl:value-of select="../wd:Strat_Output_for_Unbilled_Revenue/wd:ID[@wd:type = 'Organization_Reference_ID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>
    </xsl:template>

    <xsl:template name="Long_Term_Lines">
        <xsl:if
            test="wd:Long_Term_Deferred_Revenue_in_transaction_curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountLTDeferred"/>
                </jo:LedgerAccountReferenceID>
                <xsl:choose>
                    <xsl:when test="wd:Long_Term_Deferred_Revenue_in_transaction_curr > 0">
                        <jo:CreditAmount>
                            <xsl:value-of select="wd:Long_Term_Deferred_Revenue_in_transaction_curr"/>
                        </jo:CreditAmount>
                    </xsl:when>
                    <xsl:otherwise>
                        <jo:DebitAmount>
                            <xsl:value-of select="abs(wd:Long_Term_Deferred_Revenue_in_transaction_curr)"/>
                        </jo:DebitAmount>
                    </xsl:otherwise>
                </xsl:choose>
                <jo:Currency>
                    <xsl:value-of select="../wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
<!--                <jo:CurrencyRate>
                    <xsl:value-of select="wd:Rate_Multiplier"/>
                </jo:CurrencyRate>-->
                <xsl:choose>
                    <xsl:when test="wd:Non-Curr_Def_Rev_Base_amount > 0">
                        <jo:LedgerCreditAmount>
                            <xsl:value-of select="wd:Non-Curr_Def_Rev_Base_amount"/>
                        </jo:LedgerCreditAmount>
                    </xsl:when>
                    <xsl:otherwise>
                        <jo:LedgerDebitAmount>
                            <xsl:value-of select="abs(wd:Non-Curr_Def_Rev_Base_amount)"/>
                        </jo:LedgerDebitAmount>
                    </xsl:otherwise>
                </xsl:choose>
                <jo:Memo>
                    <xsl:value-of select="../wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <xsl:apply-templates select="wd:Other_Worktags2"/>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <!--<jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>-->
                <jo:WorktagsReferenceID jo:type="WID">
                    <xsl:value-of
                        select="../wd:Cost_Center_For_Unbilled_Revenue/wd:ID[@wd:type = 'WID']"/>
                </jo:WorktagsReferenceID>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>
        
        <xsl:if
            test="wd:Long_Term_Deferred_Revenue_in_transaction_curr != 0">
            <jo:JournalEntryLineReplacementData>
                <jo:LedgerAccountReferenceID jo:type="Ledger_Account_ID" jo:parentId="WHO_Child"
                    jo:parentType="Account_Set_ID">
                    <xsl:value-of select="$pLedgerAccountLTUnbilled"/>
                </jo:LedgerAccountReferenceID>
                <xsl:choose>
                    <xsl:when test="wd:Long_Term_Deferred_Revenue_in_transaction_curr > 0">
                        <jo:DebitAmount>
                            <xsl:value-of select="wd:Long_Term_Deferred_Revenue_in_transaction_curr"/>
                        </jo:DebitAmount>
                    </xsl:when>
                    <xsl:otherwise>
                        <jo:CreditAmount>
                            <xsl:value-of select="abs(wd:Long_Term_Deferred_Revenue_in_transaction_curr)"/>
                        </jo:CreditAmount>
                    </xsl:otherwise>
                </xsl:choose>
                <jo:Currency>
                    <xsl:value-of select="../wd:Transaction_Currency/wd:ID[@wd:type = 'Currency_ID']"/>
                </jo:Currency>
                <!--                <jo:CurrencyRate>
                    <xsl:value-of select="wd:Rate_Multiplier"/>
                </jo:CurrencyRate>-->
                <xsl:choose>
                    <xsl:when test="wd:Non-Curr_Def_Rev_Base_amount > 0">
                        <jo:LedgerDebitAmount>
                            <xsl:value-of select="wd:Non-Curr_Def_Rev_Base_amount"/>
                        </jo:LedgerDebitAmount>
                    </xsl:when>
                    <xsl:otherwise>
                        <jo:LedgerCreditAmount>
                            <xsl:value-of select="abs(wd:Non-Curr_Def_Rev_Base_amount)"/>
                        </jo:LedgerCreditAmount>
                    </xsl:otherwise>
                </xsl:choose>
                <jo:Memo>
                    <xsl:value-of select="../wd:Journal_Entry_Memo"/>
                </jo:Memo>
                <jo:WorktagsReferenceID jo:type="Revenue_Category_ID">
                    <xsl:value-of select="wd:Revenue_Category/wd:ID[@wd:type = 'Revenue_Category_ID']"/>
                </jo:WorktagsReferenceID>
                <!--<xsl:apply-templates select="wd:Other_Worktags"/>-->
                <jo:WorktagsReferenceID jo:type="Region_Reference_ID">
                    <xsl:value-of select="wd:Other_Worktags/wd:ID[@wd:type = 'Region_Reference_ID']"/>
                </jo:WorktagsReferenceID>
                <!-- Change requeste by Michelle in Mail from 03-Oct-2024 to not get the Fund from the hardoded value in the CR but from the Grant -->
<!--                <jo:WorktagsReferenceID jo:type="WID">
                    <xsl:value-of select="../wd:Fund_For_Unbilled_Revenue/wd:ID[@wd:type = 'WID']"/>
                </jo:WorktagsReferenceID>-->
                <jo:WorktagsReferenceID jo:type="WID">
                    <xsl:value-of select="wd:Fund_For_Unbilled_Revenue/wd:ID[@wd:type = 'WID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="WID">
                    <xsl:value-of
                        select="../wd:Cost_Center_For_Unbilled_Revenue/wd:ID[@wd:type = 'WID']"/>
                </jo:WorktagsReferenceID>
                <jo:WorktagsReferenceID jo:type="Organization_Reference_ID">
                    <xsl:value-of select="../wd:Strat_Output_for_Unbilled_Revenue/wd:ID[@wd:type = 'Organization_Reference_ID']"/>
                </jo:WorktagsReferenceID>
                            <jo:WorktagsReferenceID jo:type="Grant_ID">
                    <xsl:value-of select="wd:Grant/wd:ID[@wd:type = 'Grant_ID']"/>
                </jo:WorktagsReferenceID>
            </jo:JournalEntryLineReplacementData>
        </xsl:if>
    </xsl:template>

    <xsl:template match="wd:Other_Worktags2">
        <jo:WorktagsReferenceID jo:type="WID">
            <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
        </jo:WorktagsReferenceID>
    </xsl:template>

</xsl:stylesheet>
