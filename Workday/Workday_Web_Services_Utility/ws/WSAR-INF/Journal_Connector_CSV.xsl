<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:fn="http://www.w3.org/2005/xpath-functions" xmlns:xtt="urn:com.workday/xtt"
    xmlns:wd="urn:com.workday/bsvc">
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:template match="env:Envelope">
        <File xtt:separator="&#xd;&#xa;" xmlns:xtt="urn:com.workday/xtt" xtt:severity="error">
            <xtt:class xtt:name="string" xtt:reportTruncation="warning"/>
            <Header xtt:separator=",">
                <H1>AccountingJournalID</H1>
                <H2>AccountingJournalReferenceIDType</H2>
                <H3>AccountingJournalReferenceID</H3>
                <H4>Submit</H4>
                <H5>LockedinWorkday</H5>
                <H6>AddOnlyJournal</H6>
                <H7>CreateJournalwithErrors</H7>
                <H8>RoundLedgerAmounts</H8>
                <H9>JournalNumber</H9>
                <H10>CompanyReferenceIDType</H10>
                <H11>CompanyReferenceID</H11>
                <H12>Currency</H12>
                <H13>LedgerType</H13>
                <H14>BookCode</H14>
                <H15>AccountingDate</H15>
                <H16>JournalSource</H16>
                <H17>BalancingWorktagReferenceIDType</H17>
                <H18>BalancingWorktagReferenceID</H18>
                <H19>BalancingWorktag_ExternalCodeMapName</H19>
                <H20>BalancingWorktag_ExternalCodeMapValue</H20>
                <H21>RecordQuantity</H21>
                <H22>JournalEntryMemo</H22>
                <H23>JournalKey</H23>
                <H24>DocumentLink</H24>
                <H25>AdjustmentJournal</H25>
                <H26>CreateReversal</H26>
                <H27>ReversalDate</H27>
                <H28>ControlTotalAmount</H28>
                <H29>CurrencyRateType</H29>
                <H30>DisplayAccountSetID</H30>
                <H31>JournalLineOrder</H31>
                <H32>LineCompanyReferenceIDType</H32>
                <H33>LineCompanyReferenceID</H33>
                <H34>LedgerAccountReferenceID_ParentIDType</H34>
                <H35>LedgerAccountReferenceID_ParentID</H35>
                <H36>LedgerAccountReferenceIDType</H36>
                <H37>LedgerAccountReferenceID</H37>
                <H38>AlternateLedgerAccountReferenceID_ParentIDType</H38>
                <H39>AlternateLedgerAccountReferenceID_ParentID</H39>
                <H40>AlternateLedgerAccountReferenceIDType</H40>
                <H41>AlternateLedgerAccountReferenceID</H41>
                <H42>DebitAmount</H42>
                <H43>CreditAmount</H43>
                <H44>LineCurrency</H44>
                <xsl:if
                    test="env:Body/wd:Get_Journals_Response/wd:Response_Data/wd:Journal_Entry/wd:Journal_Entry_Data/wd:Journal_Entry_Line_Data/wd:Currency_Rate != 1">
                    <H45>LineCurrencyRate</H45>
                    <H46>LedgerDebitAmount</H46>
                    <H47>LedgerCreditAmount</H47>
                </xsl:if>
                <H48>Quantity</H48>
                <H49>UnitOfMeasure</H49>
                <H50>Quantity2</H50>
                <H51>UnitOfMeasure2</H51>
                <H52>LineMemo</H52>
                <H53>BudgetDate</H53>
                <H54>BalancingWorktagAffiliateIDType</H54>
                <H55>BalancingWorktagAffiliateID</H55>
                <H56>ExcludefromSpendReport</H56>
                <H57>BP_AutoComplete</H57>
                <H58>BP_Comment</H58>
                <H59>BP_WorkerReferenceIDType</H59>
                <H60>BP_WorkerReferenceID</H60>
                <H61>InterCompanyBP_AutoComplete</H61>
                <H62>InterCompanyBP_Skip</H62>
                <H63>InterCompanyBP_Comment</H63>
                <H64>InterCompanyBP_WorkerReferenceIDType</H64>
                <H65>InterCompanyBP_WorkerReferenceID</H65>
                <!--                <H66>Attachment_FileName</H66>
                <H67>Attachment_File</H67>
                <H68>Attachment_FileComment</H68>
                <H69>Attachment_FileName</H69>
                <H70>Attachment_File</H70>
                <H71>Attachment_FileComment</H71>
                <H72>Attachment_FileName</H72>
                <H73>Attachment_File</H73>
                <H74>Attachment_FileComment</H74>-->
                <H75>Worktag_Cost_Center_Reference_ID</H75>
                <H76>Worktag_Project_ID</H76>
                <H77>Worktag_Fund_ID</H77>
                <H78>Worktag_Employee_ID</H78>
                <H79>Worktag_Location_ID</H79>
                <H80>Worktag_Customer_ID</H80>
                <H81>Worktag_Region_Reference_ID</H81>
                <H82>Worktag_Spend_Category_ID</H82>
                <H83>Worktag_Organization_Reference_ID</H83>
                <H84>Worktag_Custom_Worktag_2_ID</H84>
                <H85>Worktag_Custom_Worktag_1_ID</H85>
                <H86>Worktag_Bank_Account_ID</H86>
            </Header>
            <xsl:apply-templates
                select="env:Body/wd:Get_Journals_Response/wd:Response_Data/wd:Journal_Entry"/>
            <dummy xtt:message="All journal lines have been processed" xtt:severity="info"
                xtt:omit="true"/>
        </File>
    </xsl:template>
    
    <xsl:template match="wd:Journal_Entry_Data">
        <xsl:variable name="CompanyRef"
            select="wd:Company_Reference/wd:ID[@wd:type = 'Company_Reference_ID']"/>
        <xsl:variable name="Currency" select="wd:Currency_Reference/wd:ID[@wd:type = 'Currency_ID']"/>
        <xsl:variable name="AccountingDate" select="wd:Accounting_Date"/>
        <xsl:variable name="JournalSource"
            select="wd:Journal_Source_Reference/wd:ID[@wd:type = 'Journal_Source_ID']"/>
        <xsl:variable name="Memo" select="wd:Memo"/>
        <xsl:for-each select="wd:Journal_Entry_Line_Data">
            <Record xtt:separator=",">
                <wd:AccountingJournalID xtt:class="string"> </wd:AccountingJournalID>
                <wd:AccountingJournalReferenceIDType xtt:class="string"> </wd:AccountingJournalReferenceIDType>
                <wd:AccountingJournalReferenceID xtt:class="string"> </wd:AccountingJournalReferenceID>
                <wd:Submit xtt:class="string"> </wd:Submit>
                <wd:LockedinWorkday xtt:class="string"> </wd:LockedinWorkday>
                <wd:AddOnlyJournal xtt:class="string"> </wd:AddOnlyJournal>
                <wd:CreateJournalwithErrors xtt:class="string"> </wd:CreateJournalwithErrors>
                <wd:RoundLedgerAmounts xtt:class="string"> </wd:RoundLedgerAmounts>
                <wd:JournalNumber xtt:class="string"> </wd:JournalNumber>
                <wd:CompanyReferenceIDType xtt:class="string"
                    >Company_Reference_ID</wd:CompanyReferenceIDType>
                <wd:CompanyReferenceID xtt:class="string">
                    <xsl:value-of select="$CompanyRef"/>
                </wd:CompanyReferenceID>
                
                <wd:Currency xtt:class="string">
                    <xsl:value-of select="$Currency"/>
                </wd:Currency>
                
                <!-- Add an attribute for this -->
                <wd:LedgerType xtt:class="string">Actuals</wd:LedgerType>
                
                <wd:BookCode xtt:class="string"/>
                <wd:AccountingDate xtt:class="string">
                    <xsl:value-of select="$AccountingDate"/>
                </wd:AccountingDate>
                <wd:JournalSource xtt:class="string">
                    <xsl:value-of select="$JournalSource"/>
                </wd:JournalSource>
                <wd:BalancingWorktagReferenceIDType xtt:class="string"/>
                <wd:BalancingWorktagReferenceID xtt:class="string"/>
                <wd:BalancingWorktag_ExternalCodeMapName xtt:class="string"/>
                <wd:BalancingWorktag_ExternalCodeMapValue xtt:class="string"/>
                <wd:RecordQuantity xtt:class="string"/>
                <wd:JournalEntryMemo xtt:class="string">
                    <xsl:value-of select="$Memo"/>
                </wd:JournalEntryMemo>
                <JournalKey xtt:class="string">Journal1</JournalKey>
                <DocumentLink xtt:class="string"/>
                <AdjustmentJournal xtt:class="string"/>
                <CreateReversal xtt:class="string"/>
                <ReversalDate xtt:class="string"/>
                <ControlTotalAmount xtt:class="string"/>
                <CurrencyRateType xtt:class="string">CURRENT</CurrencyRateType>
                <DisplayAccountSetID xtt:class="string"/>
                <JournalLineOrder xtt:class="string">
                    <xsl:value-of select="wd:Line_Order"/>
                </JournalLineOrder>
                <LineCompanyReferenceIDType xtt:class="string"
                    >Company_Reference_ID</LineCompanyReferenceIDType>
                <LineCompanyReferenceID xtt:class="string">
                    <xsl:value-of select="$CompanyRef"/>
                </LineCompanyReferenceID>
                <LedgerAccountReferenceID_ParentIDType xtt:class="string"
                    >Account_Set_ID</LedgerAccountReferenceID_ParentIDType>
                <LedgerAccountReferenceID_ParentID xtt:class="string">
                    <xsl:value-of select="wd:Ledger_Account_Reference/wd:ID/@wd:parent_id"/>
                </LedgerAccountReferenceID_ParentID>
                <LedgerAccountReferenceIDType xtt:class="string"
                    >Ledger_Account_ID</LedgerAccountReferenceIDType>
                <LedgerAccountReferenceID xtt:class="string">
                    <xsl:value-of
                        select="wd:Ledger_Account_Reference/wd:ID[@wd:type = 'Ledger_Account_ID']"/>
                </LedgerAccountReferenceID>
                <AlternateLedgerAccountReferenceID_ParentIDType xtt:class="string"/>
                <AlternateLedgerAccountReferenceID_ParentID xtt:class="string"/>
                <AlternateLedgerAccountReferenceIDType xtt:class="string"/>
                <AlternateLedgerAccountReferenceID xtt:class="string"/>
                <DebitAmount xtt:class="string">
                    <xsl:if test="wd:Debit_Amount != 0">
                        <xsl:value-of select="wd:Debit_Amount"/>
                    </xsl:if>
                </DebitAmount>
                <CreditAmount xtt:class="string">
                    <xsl:if test="wd:Credit_Amount != 0">
                        <xsl:value-of select="wd:Credit_Amount"/>
                    </xsl:if>
                </CreditAmount>
                <LineCurrency xtt:class="string">
                    <xsl:value-of select="wd:Currency_Reference/wd:ID[@wd:type = 'Currency_ID']"/>
                </LineCurrency>
                <xsl:if test="wd:Currency_Rate != 1">
                    <LineCurrencyRate xtt:class="string">
                        <xsl:value-of select="wd:Currency_Rate"/>
                    </LineCurrencyRate>
                    <LedgerDebitAmount xtt:class="string">
                        <xsl:if test="wd:Ledger_Debit_Amount != 0">
                            <xsl:value-of select="wd:Ledger_Debit_Amount"/>
                        </xsl:if>
                    </LedgerDebitAmount>
                    <LedgerCreditAmount xtt:class="string">
                        <xsl:if test="wd:Ledger_Credit_Amount != 0">
                            <xsl:value-of select="wd:Ledger_Credit_Amount"/>
                        </xsl:if>
                    </LedgerCreditAmount>
                </xsl:if>
                <Quantity xtt:class="string"/>
                <UnitOfMeasure xtt:class="string"/>
                <Quantity2 xtt:class="string"/>
                <UnitOfMeasure2 xtt:class="string"/>
                <LineMemo xtt:class="string">
                    <xsl:value-of select="wd:Memo"/>
                </LineMemo>
                <BudgetDate xtt:class="string"/>
                <BalancingWorktagAffiliateIDType xtt:class="string"/>
                <BalancingWorktagAffiliateID xtt:class="string"/>
                <ExcludefromSpendReport xtt:class="string"/>
                <BP_AutoComplete xtt:class="string"/>
                <BP_Comment xtt:class="string"/>
                <BP_WorkerReferenceIDType xtt:class="string"/>
                <BP_WorkerReferenceID xtt:class="string"/>
                <InterCompanyBP_AutoComplete xtt:class="string"/>
                <InterCompanyBP_Skip xtt:class="string"/>
                <InterCompanyBP_Comment xtt:class="string"/>
                <InterCompanyBP_WorkerReferenceIDType xtt:class="string"/>
                <InterCompanyBP_WorkerReferenceID xtt:class="string"/>
                <!--                <Attachment_FileName xtt:class="string"/>
                <Attachment_File xtt:class="string"/>
                <Attachment_FileComment xtt:class="string"/>
                <Attachment_FileName xtt:class="string"/>
                <Attachment_File xtt:class="string"/>
                <Attachment_FileComment xtt:class="string"/>
                <Attachment_FileName xtt:class="string"/>
                <Attachment_File xtt:class="string"/>
                <Attachment_FileComment xtt:class="string"/>-->
                <Worktag_Cost_Center_Reference_ID xtt:class="string">
                    <xsl:value-of
                        select="wd:Worktags_Reference/wd:ID[@wd:type = 'Cost_Center_Reference_ID']"
                    />
                </Worktag_Cost_Center_Reference_ID>
                <Worktag_Project_ID xtt:class="string">
                    <xsl:value-of select="wd:Worktags_Reference/wd:ID[@wd:type = 'Project_ID']"/>
                </Worktag_Project_ID>
                <Worktag_Fund_ID xtt:class="string"/>
                <Worktag_Employee_ID xtt:class="string"/>
                <Worktag_Location_ID xtt:class="string"/>
                <Worktag_Customer_ID xtt:class="string"/>
                <Worktag_Region_Reference_ID xtt:class="string"/>
                <Worktag_Spend_Category_ID xtt:class="string">
                    <xsl:value-of
                        select="wd:Worktags_Reference/wd:ID[@wd:type = 'Spend_Category_ID']"/>
                </Worktag_Spend_Category_ID>
                <Worktag_Organization_Reference_ID xtt:class="string">
                    <xsl:value-of
                        select="wd:Worktags_Reference/wd:ID[@wd:type = 'Custom_Organization_Reference_ID']"
                    />
                </Worktag_Organization_Reference_ID>
                <Worktag_Custom_Worktag_2_ID xtt:class="string">
                    <xsl:value-of
                        select="wd:Worktags_Reference/wd:ID[@wd:type = 'Custom_Worktag_2_ID']"/>
                </Worktag_Custom_Worktag_2_ID>
                <Worktag_Custom_Worktag_1_ID xtt:class="string">
                    <xsl:value-of
                        select="wd:Worktags_Reference/wd:ID[@wd:type = 'Custom_Worktag_1_ID']"/>
                </Worktag_Custom_Worktag_1_ID>
                <Worktag_Bank_Account_ID xtt:class="string"/>
                <xsl:text>&#xd;&#xa;</xsl:text>
            </Record>
        </xsl:for-each>
        
    </xsl:template>
    
</xsl:stylesheet>
