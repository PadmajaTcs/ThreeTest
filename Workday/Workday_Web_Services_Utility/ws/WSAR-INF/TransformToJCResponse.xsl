<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:jc="urn:com.workday/JournalConnector" xmlns:this="urn:this"
    exclude-result-prefixes="xs map this wd" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>

    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>

    <xsl:param name="p.Submit"/>
    <xsl:param name="p.Parameter1"/>
    <xsl:param name="p.Parameter2"/>
    <xsl:param name="p.Parameter3"/>
    <xsl:param name="p.Parameter4"/>

    <xsl:template match="wd:Journal_Entry_Data">
        <JournalConnectorFileData xmlns="urn:com.workday/JournalConnector"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xmlns:jc="urn:com.workday/JournalConnector" jc:AddOnly="true"
            jc:CreateJournalwithErrors="false">
            <jc:AccountingJournalData>
                <jc:Submit>
                    <xsl:value-of select="$p.Submit"/>
                </jc:Submit>
                <!-- Loop through xmls -->

                <xsl:apply-templates
                    select="
                        *[local-name() != 'Journal_Status_Reference' and
                        local-name() != 'Approved_by_Reference' and
                        local-name() != 'Journal_Entry_Reference' and
                        local-name() != 'Journal_Number' and
                        local-name() != 'Originated_By_Reference' and
                        local-name() != 'Total_Ledger_Debits' and
                        local-name() != 'Creation_Date' and
                        local-name() != 'Last_Updated_Date']"/>

            </jc:AccountingJournalData>
        </JournalConnectorFileData>
    </xsl:template>


    <!--
        Matching node that does not have reference in name
        -->

    <xsl:template
        match="
            wd:Journal_Entry_Data/*[not(matches(local-name(), '_Reference$')) and
            local-name() != 'Journal_Entry_Line_Data' and
            local-name() != 'Memo' and
            local-name() != 'Total_Ledger_Credits']">
        <xsl:element name="jc:{this:RemoveUnderscore(local-name())}">
            <xsl:value-of select="."/>
        </xsl:element>
    </xsl:template>

    <!--
        Matching node that has reference in name
        -->

    <xsl:template
        match="
            wd:Journal_Entry_Data/*[matches(local-name(), '_Reference$') and
            local-name() != 'Currency_Reference' and
            local-name() != 'Ledger_Type_Reference' and
            local-name() != 'Ledger_Period_Reference' and
            local-name() != 'Ledger_Reference' and
            local-name() != 'Journal_Source_Reference']">
        <xsl:element name="jc:{this:getReference(local-name())}">
            <xsl:attribute name="jc:type">WID</xsl:attribute>
            <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
        </xsl:element>
    </xsl:template>

    <!--
        Matching for Memo
        -->

    <xsl:template match="wd:Journal_Entry_Data/wd:Memo">
        <jc:JournalEntryMemo>
            <xsl:value-of select="."/>
        </jc:JournalEntryMemo>
    </xsl:template>

    <!--
        Matching for ControlTotalAmount
        -->

    <xsl:template match="wd:Journal_Entry_Data/wd:Total_Ledger_Credits">
        <jc:ControlTotalAmount>
            <xsl:value-of select="."/>
        </jc:ControlTotalAmount>
    </xsl:template>

    <!--
        Matching the lines
        -->

    <xsl:template match="wd:Journal_Entry_Line_Data">
        <jc:JournalEntryLineReplacementData>
            <xsl:apply-templates select="*[local-name() != 'Journal_Line_Number']"/>
        </jc:JournalEntryLineReplacementData>
    </xsl:template>

    <!--
        Manage Currency Reference both at header and line
        -->
    <xsl:template match="wd:Currency_Reference">
        <jc:Currency>
            <xsl:value-of select="wd:ID[@wd:type = 'Currency_ID']"/>
        </jc:Currency>
    </xsl:template>

    <!--
        Manage Journal Source Reference both at header and line
        -->
    <xsl:template match="wd:Journal_Source_Reference">
        <jc:JournalSource>
            <xsl:value-of select="wd:ID[@wd:type = 'Journal_Source_ID']"/>
        </jc:JournalSource>
    </xsl:template>

    <!--
        Manage Account Reference both at header and line
        -->
    <xsl:template match="wd:Ledger_Account_Reference">
        <jc:LedgerAccountReferenceID jc:type="Ledger_Account_ID" jc:parentId="{$p.Parameter2}"
            jc:parentType="{$p.Parameter3}">
            <xsl:value-of select="wd:ID[@wd:type = 'Ledger_Account_ID']"/>
        </jc:LedgerAccountReferenceID>
    </xsl:template>


    <!--
        Manage Ledger Reference both at header
        -->
    <xsl:template match="wd:Ledger_Type_Reference">
        <jc:LedgerType>
            <xsl:value-of select="$p.Parameter1"/>
        </jc:LedgerType>
    </xsl:template>

    <!--
        Matching node that does not have reference in name
        -->

    <xsl:template match="wd:Journal_Entry_Line_Data/*[not(matches(local-name(), '_Reference$'))]">
        <xsl:element name="jc:{this:RemoveUnderscore(local-name())}">
            <xsl:value-of select="."/>
        </xsl:element>
    </xsl:template>

    <!--
        Matching node that has reference in name
        -->

    <xsl:template
        match="
            wd:Journal_Entry_Line_Data/*[matches(local-name(), '_Reference$') and
            local-name() != 'Currency_Reference' and
            local-name() != 'Ledger_Account_Reference']">
        <xsl:element name="jc:{this:getReference(local-name())}">
            <xsl:attribute name="jc:type">WID</xsl:attribute>
            <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
        </xsl:element>
    </xsl:template>

    <!-- 
        This variable contains a mapping from input element name to output element name.  We can use this
        to provide common template handling of reference or value types without needing to produce a
        separate template for each.  Note that only element names that are different are necessary here.
    -->

    <xsl:variable name="ReplacementGroupElementMap" as="map(xs:string,xs:string)"
        select="map{'Get_Journals_Request/Submit_Accounting_Journal_Request/Journal_Entry_Line_Data':'Journal_Entry_Line_Replacement_Data',
        'Get_Journals_Request/Import_Accounting_Journal_Request/Journal_Entry_Line_Data':'Journal_Entry_Line_Replacement_Data',
        'Get_Journals_Request/Import_Accounting_Journal_Request/Memo':'Journal_Entry_Memo',
        'Get_Journals_Request/Submit_Accounting_Journal_Request/Memo':'Journal_Entry_Memo',
        'Get_Purchase_Orders_Request/Submit_Purchase_Order_Request/Goods_Line_Data':'Goods_Line_Replacement_Data',
        'Get_Purchase_Orders_Request/Submit_Purchase_Order_Request/Deliverables_Line_Data':'Deliverables_Line_Replacement_Data',
        'Get_Purchase_Orders_Request/Submit_Purchase_Order_Request/Service_Line_Data':'Service_Line_Replacement_Data'}"/>

    <!-- 
        Takes local name and removes all underscores 
    -->
    <xsl:function name="this:RemoveUnderscore" as="xs:string">
        <xsl:param name="elementname" as="xs:string"/>

        <xsl:sequence select="replace($elementname, '_', '')"/>

    </xsl:function>


    <!-- 
        Checks to see if map returns anything. If not uses local-name 
    -->
    <xsl:function name="this:getReference" as="xs:string">
        <xsl:param name="elementname" as="xs:string"/>
        <xsl:sequence select="concat(replace($elementname, '_', ''), 'ID')"/>
    </xsl:function>

</xsl:stylesheet>
