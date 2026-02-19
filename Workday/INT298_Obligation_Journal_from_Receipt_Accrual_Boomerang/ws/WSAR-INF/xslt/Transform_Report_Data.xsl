<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="http://this.com"
    xmlns:ssk="urn:com.workday.custom.ssk.common"
    exclude-result-prefixes="xs math this"
    version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <xsl:param name="globalApiVersion"/>
    <xsl:param name="p.ledger.type"/>
    <xsl:param name="p.journal.source"/>
    
    <xsl:param name="obligation.lookup.data" select="document('mctx:vars/obligation.journal.account.map')"/>
    
    <xsl:param name="add.only" as="xs:boolean" select="true()"/>    
    <xsl:param name="auto.complete" as="xs:boolean" select="true()"/>
    <xsl:param name="submit.journal"  as="xs:boolean" select="true()"/>
    <xsl:param name="disable.optional.worktag.balancing"  as="xs:integer" select="0"/>
    <xsl:param name="create.reversal"  as="xs:integer" select="1"/>
    
    <xsl:template match="wd:Report_Data">
        <root>            
            <xsl:for-each-group select="wd:Report_Entry/copy-of()" group-by="wd:Journal_group/wd:Journal">
                <!--  <xsl:variable name="journal" select="current-group()[position()=1]/wd:Journal_group/wd:Journal"/>
                <xsl:message select="ssk:createMessage('info', $journal/@wd:Descriptor, $journal/@wd:Descriptor || ' receipt accrual has been processed to generate obligation journal.', $journal/wd:ID[@wd:type='WID'])" />
                -->
                
                <wd:Submit_Accounting_Journal_Request
                    xmlns:wd="urn:com.workday/bsvc"
                    wd:version="{$globalApiVersion}"
                    wd:Add_Only="{$add.only}">
                    <wd:Business_Process_Parameters>
                        <wd:Auto_Complete><xsl:value-of select="$auto.complete"/></wd:Auto_Complete>
                    </wd:Business_Process_Parameters>
                    <wd:Accounting_Journal_Data xmlns:wd="urn:com.workday/bsvc">
                        
                        <wd:Submit><xsl:value-of select="$submit.journal"/></wd:Submit>
                        <wd:Disable_Optional_Worktag_Balancing><xsl:value-of select="$disable.optional.worktag.balancing"/></wd:Disable_Optional_Worktag_Balancing>
                        <wd:Company_Reference>
                            <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="current-group()[position()=1]/wd:Journal_group/wd:Company/wd:ID[@wd:type='Company_Reference_ID']"/></wd:ID>
                        </wd:Company_Reference>
                        <wd:Ledger_Type_Reference>
                            <wd:ID wd:type="Ledger_Type_ID"><xsl:value-of select="$p.ledger.type"/></wd:ID>
                        </wd:Ledger_Type_Reference>
                        <wd:Accounting_Date><xsl:value-of select="current-group()[position()=1]/wd:Journal_group/wd:Accounting_Date"/></wd:Accounting_Date>
                        <wd:Journal_Source_Reference>
                            <wd:ID wd:type="Journal_Source_ID"><xsl:value-of select="$p.journal.source"/></wd:ID> 
                        </wd:Journal_Source_Reference>
                        
                        <xsl:if test="current-group()[position()=1]/wd:Journal_group/wd:Journal_Memo">
                            <wd:Journal_Entry_Memo><xsl:value-of select="current-group()[position()=1]/wd:Journal_group/wd:Journal_Memo"/></wd:Journal_Entry_Memo>
                        </xsl:if>
                        <wd:Create_Reversal><xsl:value-of select="$create.reversal"/></wd:Create_Reversal>
                        <wd:External_Reference_ID><xsl:value-of select="current-group()[position()=1]/wd:Journal_group/wd:Journal/wd:ID[@wd:type='WID']"/></wd:External_Reference_ID>
                        <wd:Balancing_Worktag_Reference>
                            <wd:ID wd:type='WID'><xsl:value-of select="current-group()[position()=1]/wd:Worktags[wd:ID/@wd:type='Region_Reference_ID']/wd:ID[@wd:type='WID']/text()"/></wd:ID>
                        </wd:Balancing_Worktag_Reference>
                        <xsl:for-each select="current-group()">
                            <xsl:variable name="line.order" select="this:pad-integer-to-length(position(), 6)"/> <!--Convert number to lower case letter. Adding 96 returns the ascii code. e.g. 97=a, 98b etc.-->
                            <xsl:variable name="ledger.account" select="wd:Ledger_Account_ID"/>
                            <xsl:variable name="obligation.account.mapped" select="$obligation.lookup.data/wd:Integration_Map_Data/wd:Integration_Map_Value_Data[wd:External_Value_Data/wd:Text=$ledger.account]/wd:Internal_Value_Data/wd:Text"/>
                            <xsl:variable name="obligation.account" select="if ($obligation.account.mapped) then ($obligation.account.mapped) else ($ledger.account)"/>
                            
                            <wd:Journal_Entry_Line_Replacement_Data>
                                <wd:Line_Order><xsl:value-of select="$line.order"/></wd:Line_Order>
                                <wd:Line_Company_Reference>
                                    <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="wd:Line_Company/wd:ID[@wd:type='Company_Reference_ID']"/></wd:ID>
                                </wd:Line_Company_Reference>
                                <wd:Ledger_Account_Reference>
                                    <wd:ID wd:type="Ledger_Account_ID" wd:parent_id="{wd:Account_Set/wd:ID[@wd:type='Account_Set_ID']}"
                                        wd:parent_type="Account_Set_ID">
                                        <xsl:value-of select="$obligation.account"/>
                                    </wd:ID> 
                                </wd:Ledger_Account_Reference>
                                <wd:Currency_Reference>
                                    <wd:ID wd:type="Currency_ID">
                                        <xsl:value-of select="wd:Line_Currency/wd:ID[@wd:type='Currency_ID']"/>
                                    </wd:ID>
                                </wd:Currency_Reference>
                                <wd:Exclude_from_Spend_Report><xsl:value-of select="wd:Exclude_Spend_Report"/></wd:Exclude_from_Spend_Report>
                                <xsl:for-each select="wd:Worktags">
                                    <wd:Worktags_Reference>
                                        <wd:ID wd:type="WID">
                                            <xsl:value-of select="wd:ID[@wd:type='WID']"/>
                                        </wd:ID>
                                    </wd:Worktags_Reference>
                                </xsl:for-each>
                                
                                <xsl:choose>
                                    <xsl:when test="xs:decimal(wd:Credit_Amount) > 0">
                                        <wd:Debit_Amount><xsl:value-of select="wd:Credit_Amount"/></wd:Debit_Amount>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <wd:Credit_Amount><xsl:value-of select="wd:Debit_Amount"/></wd:Credit_Amount>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </wd:Journal_Entry_Line_Replacement_Data>
                        </xsl:for-each>
                    </wd:Accounting_Journal_Data>
                </wd:Submit_Accounting_Journal_Request>
            </xsl:for-each-group>
        </root>        
    </xsl:template>
        
    <xsl:function name="this:pad-integer-to-length" as="xs:string">
        <xsl:param name="integerToPad" as="xs:anyAtomicType?"/>
        <xsl:param name="length" as="xs:integer"/>
        
        <xsl:sequence select="concat
            (this:repeat-string('0',$length - string-length(string($integerToPad))),string($integerToPad))"/>
    </xsl:function>
    
    <xsl:function name="this:repeat-string" as="xs:string">
        <xsl:param name="stringToRepeat" as="xs:string?"/>
        <xsl:param name="count" as="xs:integer"/>
        
        <xsl:sequence select="string-join((for $i in 1 to $count return $stringToRepeat),'')"/>
    </xsl:function>
    
    <xsl:function name="ssk:createMessage">
        <xsl:param name="level" as="xs:string"/>
        <xsl:param name="message" as="xs:string"/>
        <xsl:param name="details" as="xs:string?"/>
        <xsl:param name="referenceId" as="xs:string"/>
        
        <xsl:message>
            <xsl:value-of select="concat(
                '&lt;lm&gt;',
                '&lt;l&gt;', lower-case($level), '&lt;/l&gt;', 
                '&lt;m&gt;', $message, '&lt;/m&gt;', 
                '&lt;d&gt;', $details, '&lt;/d&gt;', 
                '&lt;r&gt;', $referenceId, '&lt;/r&gt;',
                '&lt;/lm&gt;'
                )"/>
        </xsl:message>
    </xsl:function>
</xsl:stylesheet>
