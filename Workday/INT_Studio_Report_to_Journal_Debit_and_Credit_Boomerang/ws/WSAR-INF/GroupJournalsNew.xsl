<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:this="this.namespace"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    exclude-result-prefixes="xs"
    expand-text="yes"
    version="3.0">
    
    <xsl:param name="auto.complete" as="xs:boolean" select="false()"/>
    <xsl:param name="submit.journal"  as="xs:boolean" select="false()"/>
    <xsl:param name="globalApiVersion" />
    
    <!--Create one journal for each unique group-->
    <xsl:accumulator name="group.key" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="*:Report_Entry" phase="start" select="''"/>
        
        <xsl:accumulator-rule match="*:Company/*:ID[@*:type='Company_Reference_ID']/text()" select="concat($value,'CO=',.,'|')"/>
        <xsl:accumulator-rule match="*:Ledger/text()" select="concat($value,'LD=',.,'|')"/>
        <xsl:accumulator-rule match="*:Activate_Multicurrency/text()" select="concat($value,'MC=',.,'|')"/>
        <xsl:accumulator-rule match="*:Book_Code/*:ID[@*:type='Book_Code_ID']/text()" select="concat($value,'BC=',.,'|')"/>
        <xsl:accumulator-rule match="*:ID[@*:type='Journal_Source_ID']/text()" select="concat($value,'JS=',.,'|')"/>
        <xsl:accumulator-rule match="*:Accounting_Date/text()" select="concat($value,'AD=',.,'|')"/>
        <xsl:accumulator-rule match="*:Adjustment_Journal/text()" select="concat($value,'AJ=',.,'|')"/>
        <xsl:accumulator-rule match="*:Generate_a_Reversal/text()" select="concat($value,'RV=',.,'|')"/>
        <xsl:accumulator-rule match="*:Journal_Memo/text()"  select="concat($value,'JM=',.,'|')"/>
        <xsl:accumulator-rule match="*:Balancing_Worktag/*:ID[@*:type='WID']/text()" select="concat($value,'BW=',.,'|')"/>
        <xsl:accumulator-rule match="*:Optional_Balancing_Worktag/*:ID[@*:type='WID']/text()" select="concat($value,'OW=',.,'|')"/>
        <xsl:accumulator-rule match="*:Disable_Optional_Worktag_Balancing/text()" select="concat($value,'DO=',.,'|')"/>
        
    </xsl:accumulator>
    
    <!--Accumulte the fields needed to output one journal line -->
    <xsl:accumulator name="group.value" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="*:Report_Entry" phase="start" select="''"/>
     
       
        <xsl:accumulator-rule match="*:Disable_Optional_Worktag_Balancing/text()" select="concat($value,'WB=',.,'|')"/>
       
        
        <xsl:accumulator-rule match="*:Credit_Line_Company/*:ID[@*:type='Company_Reference_ID']/text()" select="concat($value,'CC=',.,'|')"/>
        <xsl:accumulator-rule match="*:Debit_Line_Company/*:ID[@*:type='Company_Reference_ID']/text()" select="concat($value,'DC=',.,'|')"/>
        <xsl:accumulator-rule match="*:Account_Set/*:ID[@*:type='Account_Set_ID']/text()" select="concat($value,'AS=',.,'|')"/>
        <xsl:accumulator-rule match="*:Credit_Ledger_Account/text()" select="concat($value,'CA=',.,'|')"/>
        <xsl:accumulator-rule match="*:Debit_Ledger_Account/text()" select="concat($value,'DX=',.,'|')"/>
        <xsl:accumulator-rule match="*:Tx_Amount_Credit/text()" select="concat($value,'TX=',.,'|')"/>
        <xsl:accumulator-rule match="*:Tx_Amount_Debit/text()"  select="concat($value,'TXD=',.,'|')"/>
        <xsl:accumulator-rule match="*:Tx_Currency/*:ID[@*:type='Currency_ID']/text()" select="concat($value,'CY=',.,'|')"/>
        <xsl:accumulator-rule match="*:Currency_Rate/text()" select="concat($value,'CR=',.,'|')"/>
        <xsl:accumulator-rule match="*:Ledger_Credit_Amount/text()" select="concat($value,'AM=',.,'|')"/>
        <xsl:accumulator-rule match="*:Credit_Line_Memo/text()" select="concat($value,'LM=',.,'|')"/>
        <xsl:accumulator-rule match="*:Debit_Line_Memo/text()" select="concat($value,'DM=',.,'|')"/>
        <xsl:accumulator-rule match="*[starts-with(local-name(),'Credit_Worktag')]/*:ID[@*:type='WID']/text()" select="concat($value,'CW=',.,'|')"/>      
        <xsl:accumulator-rule match="*[starts-with(local-name(),'Debit_Worktag')]/*:ID[@*:type='WID']/text()" select="concat($value,'DW=',.,'|')"/>
        
        
        <xsl:accumulator-rule match="*:Credit_Exclude_from_Spend/text()" select="concat($value,'CE=',.,'|')"/>
        <xsl:accumulator-rule match="*:Debit_Exclude_from_Spend/text()" select="concat($value,'DE=',.,'|')"/>
        <xsl:accumulator-rule match="*:Credit_Inter_Worktag_Affiliate/*:ID[@*:type='WID']/text()" select="concat($value,'CI=',.,'|')"/>
        <xsl:accumulator-rule match="*:Credit_Intercompany_Affiliate/*:ID[@*:type='WID']/text()" select="concat($value,'CIA=',.,'|')"/>
        <xsl:accumulator-rule match="*:Debit_Inter_Worktag_Affiliate/*:ID[@*:type='WID']/text()" select="concat($value,'DI=',.,'|')"/>
        <xsl:accumulator-rule match="*:Debit_Intercompany_Affiliate/*:ID[@*:type='WID']/text()" select="concat($value,'DIA=',.,'|')"/>
   
    </xsl:accumulator>
    
    <xsl:accumulator name="Grouping" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="*:Base_Currency" phase="end">
            <xsl:variable name="key" select="accumulator-before('group.key')"/>
            <xsl:variable name="group.value" select="accumulator-before('group.value')"/>
            
            <xsl:variable name="new.value" as="xs:string">
                <xsl:choose>
                    <xsl:when test="map:contains($value,$key)">
                        <xsl:value-of select="concat(map:get($value,$key),'^',$group.value)"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$group.value"/>
                    </xsl:otherwise>
                    
                </xsl:choose>
            </xsl:variable>
            <xsl:sequence select="map:put($value, $key,$new.value)"/>
        </xsl:accumulator-rule>
    </xsl:accumulator>
    
    
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    
    <!--group-by="*:Company/@*:Descriptor, *:Journal_Source/@*:Descriptor, *:Accounting_Date, *:Adjustment_Journal, *:Generate_a_Reversal">-->
    
    <xsl:template match="/">
        <root>
            <xsl:apply-templates/>
            <xsl:variable name="groups" select="accumulator-after('Grouping')"/>
            
            <xsl:for-each select="map:keys($groups)">
               <!-- <Group>-->
                    <xsl:variable name="key" select="."/>
                  
      
                    <xsl:variable name="keyfields">
                        <xsl:for-each select="tokenize($key,'\|')">
                            <param code="{substring-before(.,'=')}">
                                <xsl:value-of select="substring-after(.,'=')"/>
                            </param>
                        </xsl:for-each>
                    </xsl:variable>
                                
                <wd:Import_Accounting_Journal_Request
                    xmlns:wd="urn:com.workday/bsvc"
                    wd:Add_Only="true"
                    wd:Create_Journal_with_Errors="true">
                    
                    <wd:Accounting_Journal_Data xmlns:wd="urn:com.workday/bsvc">
                        
                        <wd:Submit><xsl:value-of select="$submit.journal"/></wd:Submit>
                        <wd:Disable_Optional_Worktag_Balancing><xsl:value-of select="$keyfields/param[@code='DO']"/></wd:Disable_Optional_Worktag_Balancing>
                        
                        <wd:Company_Reference>
                            <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="$keyfields/param[@code='CO']"/></wd:ID>
                        </wd:Company_Reference>
                        <wd:Ledger_Type_Reference>
                            <wd:ID wd:type="Ledger_Type_ID"><xsl:value-of select="$keyfields/param[@code='LD']"/></wd:ID>
                        </wd:Ledger_Type_Reference>
                        <xsl:if test="$keyfields/param[@code='BC']">
                            <wd:Book_Code_Reference>
                                <wd:ID wd:type="Book_Code_ID"><xsl:value-of select="$keyfields/param[@code='BC']"/></wd:ID>
                            </wd:Book_Code_Reference>
                        </xsl:if>
                        <wd:Accounting_Date><xsl:value-of select="$keyfields/param[@code='AD']"/></wd:Accounting_Date>
                        <wd:Journal_Source_Reference>
                            <wd:ID wd:type="Journal_Source_ID"><xsl:value-of select="$keyfields/param[@code='JS']"/></wd:ID> 
                        </wd:Journal_Source_Reference>
                        
                        <xsl:if test="$keyfields/param[@code='BW']">
                            <wd:Balancing_Worktag_Reference>
                                <wd:ID wd:type="WID"><xsl:value-of select="$keyfields/param[@code='BW']"/></wd:ID>
                            </wd:Balancing_Worktag_Reference>
                        </xsl:if>
                        
                        <xsl:if test="$keyfields/param[@code='OW']">                               
                            <wd:Optional_Balancing_Worktags_Reference>
                                <wd:ID wd:type="WID"><xsl:value-of select="$keyfields/param[@code='OW']"/></wd:ID>
                            </wd:Optional_Balancing_Worktags_Reference>
                        </xsl:if>
                        
                        <xsl:if test="$keyfields/param[@code='JM']">
                            <wd:Journal_Entry_Memo><xsl:value-of select="$keyfields/param[@code='JM']"/></wd:Journal_Entry_Memo>
                        </xsl:if>
                        <wd:Adjustment_Journal><xsl:value-of select="$keyfields/param[@code='AJ']"/></wd:Adjustment_Journal>               
                        <wd:Create_Reversal><xsl:value-of select="$keyfields/param[@code='RV']"/></wd:Create_Reversal>
                        <xsl:if test="$keyfields/param[@code='RD']">
                            <wd:Reversal_Date><xsl:value-of select="$keyfields/param[@code='RD']"/></wd:Reversal_Date>
                        </xsl:if>
                        
                        <!--The value of the current map will contain all the journal lines separated by ^-->
                        <xsl:for-each select="tokenize(map:get($groups,.),'\^')">
               
                            <xsl:variable name="lines">
                                <xsl:for-each select="tokenize(.,'\|')">
                                    <param code="{substring-before(.,'=')}">
                                        <xsl:value-of select="substring-after(.,'=')"/>
                                    </param>
                                </xsl:for-each>
                            </xsl:variable>
                                     
                            <xsl:variable name="pos" select="(position() *2) - 1"/>
                                  
                                    <!--CREDIT-->
                                    <wd:Journal_Entry_Line_Replacement_Data>
                                        
                                        <wd:Line_Order><xsl:value-of select="codepoints-to-string($pos+96)"/></wd:Line_Order> <!--Convert number to lower case letter. Adding 96 returns the ascii code. e.g. 97=a, 98b etc.-->
                                        <wd:Line_Company_Reference>
                                            <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="$lines/param[@code='CC']"/></wd:ID>
                                        </wd:Line_Company_Reference> 
                                        <wd:Ledger_Account_Reference>
                                            <wd:ID wd:type="Ledger_Account_ID" wd:parent_id="{$lines/param[@code='AS']}"
                                                wd:parent_type="Account_Set_ID">
                                                <xsl:value-of select="$lines/param[@code='CA']"/>
                                            </wd:ID> 
                                        </wd:Ledger_Account_Reference>
                                        
                                        
                                        <wd:Credit_Amount><xsl:value-of select="$lines/param[@code='TX']"/></wd:Credit_Amount>    
                                        <wd:Currency_Reference>
                                            <wd:ID wd:type="Currency_ID">
                                                <xsl:value-of select="$lines/param[@code='CY']"/>
                                            </wd:ID>
                                        </wd:Currency_Reference>
                                        <xsl:if test="$lines/param[@code='CR']"><wd:Currency_Rate><xsl:value-of select="$lines/param[@code='CR']"/></wd:Currency_Rate></xsl:if>
                                        
                                        <!--   <wd:Ledger_Credit_Amount><xsl:value-of select="*:Ledger_Credit_Amount"/></wd:Ledger_Credit_Amount>-->
                                        
                                        <xsl:if test="$lines/param[@code='LM']"><wd:Memo><xsl:value-of select="$lines/param[@code='LM']"/></wd:Memo></xsl:if>
                                        
                                        <xsl:for-each select="$lines/param[@code='CW']">
                                            <wd:Worktags_Reference>
                                                <wd:ID wd:type="WID">
                                                    <xsl:value-of select="."/>
                                                </wd:ID>
                                            </wd:Worktags_Reference>
                                        </xsl:for-each>
                                        
                                        <xsl:if test="$lines/param[@code='CIA']!=''">
                                            <wd:Worktags_Reference>
                                                <wd:ID wd:type="WID">
                                                    <xsl:value-of select="$lines/param[@code='CIA']"/>
                                                </wd:ID>
                                            </wd:Worktags_Reference>
                                        </xsl:if>
                                        <xsl:if test="$lines/param[@code='CI']!=''">
                                            <wd:Balancing_Worktag_Affiliate_Reference>
                                                <wd:ID wd:type="WID">
                                                    <xsl:value-of select="$lines/param[@code='CI']"/>
                                                </wd:ID>
                                            </wd:Balancing_Worktag_Affiliate_Reference>
                                        </xsl:if>
                                        
                                        <wd:Exclude_from_Spend_Report>
                                            <xsl:value-of select="if ($lines/param[@code='CE']) then 1 else 0"/>
                                        </wd:Exclude_from_Spend_Report>
                                    </wd:Journal_Entry_Line_Replacement_Data>
                                  
                                  
                                    <!--DEBIT-->
                                    <wd:Journal_Entry_Line_Replacement_Data>
                                        <wd:Line_Order><xsl:value-of select="codepoints-to-string($pos+97)"/></wd:Line_Order>
                                        
                                        <wd:Line_Company_Reference>
                                            <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="$lines/param[@code='DC']"/></wd:ID>
                                        </wd:Line_Company_Reference> 
                                    
                                        <wd:Ledger_Account_Reference>
                                            <wd:ID wd:type="Ledger_Account_ID" wd:parent_id="{$lines/param[@code='AS']}"
                                                wd:parent_type="Account_Set_ID">
                                                <xsl:value-of select="$lines/param[@code='DX']"/>
                                            </wd:ID> 
                                        </wd:Ledger_Account_Reference>
                                        
                                        
                                        <wd:Debit_Amount><xsl:value-of select="$lines/param[@code='TXD']"/></wd:Debit_Amount>
                                        
                                        <wd:Currency_Reference>
                                            <wd:ID wd:type="Currency_ID">
                                                <xsl:value-of select="$lines/param[@code='CY']"/>
                                            </wd:ID>
                                        </wd:Currency_Reference>
                                        <xsl:if test="$lines/param[@code='CR']"><wd:Currency_Rate><xsl:value-of select="$lines/param[@code='CR']"/></wd:Currency_Rate></xsl:if>
                                        
                                        <!--    <wd:Ledger_Debit_Amount><xsl:value-of select="*:Ledger_Debit_Amount"/></wd:Ledger_Debit_Amount>-->
                                        <xsl:if test="$lines/param[@code='DM']"><wd:Memo><xsl:value-of select="$lines/param[@code='DM']"/></wd:Memo></xsl:if>
                                        
                                        <xsl:for-each select="$lines/param[@code='DW']">
                                            <wd:Worktags_Reference>
                                                <wd:ID wd:type="WID">
                                                    <xsl:value-of select="."/>
                                                </wd:ID>
                                            </wd:Worktags_Reference>
                                        </xsl:for-each>
                                        
                                        <xsl:if test="$lines/param[@code='DIA']!=''">
                                            <wd:Worktags_Reference>
                                                <wd:ID wd:type="WID">
                                                    <xsl:value-of select="$lines/param[@code='DIA']"/>
                                                </wd:ID>
                                            </wd:Worktags_Reference>
                                        </xsl:if>
                                        
                                        <xsl:if test="$lines/param[@code='DI']!=''">
                                            <wd:Balancing_Worktag_Affiliate_Reference>
                                                <wd:ID wd:type="WID">
                                                    <xsl:value-of select="$lines/param[@code='DI']"/>
                                                </wd:ID>
                                            </wd:Balancing_Worktag_Affiliate_Reference>
                                        </xsl:if>
                                        
                                        <wd:Exclude_from_Spend_Report>
                                            <xsl:value-of select="if ($lines/param[@code='DE']) then 1 else 0"/>
                                        </wd:Exclude_from_Spend_Report>
                                        
                                    </wd:Journal_Entry_Line_Replacement_Data>  
                                    
                                    
                                    
                        <!--</Val>-->
                    </xsl:for-each>
     
                    </wd:Accounting_Journal_Data>
                </wd:Import_Accounting_Journal_Request>
            </xsl:for-each>
            
            
            
            
            
                     
             
        </root>   
        
    </xsl:template>
    
    
    <xsl:template match="*:Report_Entry">
        
    </xsl:template>
    
    <xsl:function name="this:getIDType">
        <xsl:param name="current"/>
        <xsl:value-of>
            <xsl:choose>
                <xsl:when test="count($current/*:ID)=1"><xsl:value-of select="$current/*:ID/@*:type"/></xsl:when>
                <xsl:when test="count($current/*:ID)>2"><xsl:value-of select="$current/*:ID[position()=last()]/@*:type"/></xsl:when>
                <xsl:otherwise><xsl:value-of select="$current/*:ID[@*:type!='WID']/@*:type"/></xsl:otherwise>
            </xsl:choose>
        </xsl:value-of>
    </xsl:function>

    
</xsl:stylesheet>
