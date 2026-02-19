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
    
    
    <xsl:variable name="Payload">
        <xsl:copy-of select="/"/>
    </xsl:variable>
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:template match="/">
        <note>
            
            
            
            <xsl:for-each select="/root/wd:Response_Data/wd:Report_Entry/wd:Spend_Category_Object">
                
                <xsl:variable name="SpendCatID">
                    <xsl:value-of select="wd:ID[@wd:type = 'Spend_Category_ID']"/>
                </xsl:variable>
                
                
                <xsl:if
                    test="not(/root/wd:Response_Data/wd:Report_Entry/wd:Spend_Category_for_Item/wd:ID[@wd:type = 'Spend_Category_ID'] = $SpendCatID)">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        
                        <xsl:value-of
                            select="concat('Spend Category ', $doublequote, @wd:Descriptor, $doublequote, ' is not referenced on an Expense Item. This could confuse workers if they search for an Expense Item using Spend Category.')"/>
                        
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0036', $detailsMessage, $widString)"/>
                </xsl:if>
                
                
                <xsl:if test="starts-with($SpendCatID, 'RESOURCE_CATEGORY') or starts-with($SpendCatID, 'SPEND_CATEGORY')">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        
                        <xsl:value-of
                            select="concat('Spend Category ', $doublequote, @wd:Descriptor, $doublequote, ' has a default Reference Id.  Spend Category Reference IDs should either be meaningful values or follow a naming convention that supports integrations.')"/>
                        
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0037', $detailsMessage, $widString)"/>
                </xsl:if>
                
                <xsl:if test="../wd:Spend_Category_Usages[@wd:Descriptor = 'Expense'] and not(exists(../wd:Spend_Category_Hierarchy_Object))">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        
                        <xsl:value-of
                            select="concat('Spend Category ', $doublequote, @wd:Descriptor, $doublequote, ' identified for Expense Usage is not included in a Spend Category Hierarchy.')"/>
                        
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0038', $detailsMessage, $widString)"/>
                </xsl:if>
                
                
                <!--        <xsl:if test="not(../wd:Spend_Category_Hierarchy_Object)">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        
                        <xsl:value-of
                            select="concat('Spend Category ', $doublequote, @wd:Descriptor, $doublequote, ' identified for Expense Usage is not included in a Spend Category Hierarchy.')"/>
                        
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0038', $detailsMessage, $widString)"/>
                </xsl:if> -->
                
                
                
                <!--                <xsl:if test="not(../wd:Spend_Category_Hierarchy_Object)">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        
                        <xsl:value-of
                            select="concat('Spend Category ', $doublequote, @wd:Descriptor, $doublequote, ' identified for Expense Usage is not included in a Spend Category Hierarchy.')"/>
                        
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0038', $detailsMessage, $widString)"/>
                </xsl:if>-->
                
                <xsl:if test="../wd:Spend_Category_is_Tracked=1">
                    <xsl:variable name="wid">
                        <xsl:value-of select="wd:ID[@wd:type = 'WID']"/>
                    </xsl:variable>
                    <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                    <xsl:variable name="detailsMessage">
                        
                        <xsl:value-of
                            select="concat('Spend Category ', $doublequote, @wd:Descriptor, $doublequote, ' is identified for Expense Usage and is also identified as ',$doublequote,'Trackable',$doublequote,'. Ensure a process is in place to review Expense Reports using this Spend Category to determine if an asset should be manually registered.')"/>
                        
                    </xsl:variable>
                    
                    <xsl:copy-of select="wd:addNode('EX-0049', $detailsMessage, $widString)"/>
                </xsl:if>
            </xsl:for-each>
            
            <!-- EX-0054 -->
            <!-- Find Spend Categories with Expense Usage -->
            <xsl:variable name="expenseUsage" select="/root/wd:Response_Data/wd:Report_Entry[wd:Expense_Usage = '1']/wd:Spend_Category/wd:ID[@wd:type='Spend_Category_ID']"/>
            <xsl:variable name="distinctSpendCategories" select="distinct-values(($expenseUsage))"/>
            
            <!-- Find Spend Category Hierarchies of the Spend Categories with Expense Usage -->
            <xsl:variable name="psiSpendHierarchies" select="/root/wd:Response_Data/wd:Report_Entry[wd:Spend_Category[wd:ID = $distinctSpendCategories]]/wd:Spend_Category_Hierarchies/wd:ID[@wd:type='Resource_Category_Hierarchy_ID']"/>
            <xsl:variable name="distinctSpendHierarchies" select="distinct-values($psiSpendHierarchies)"/>
            
            <xsl:for-each select="/root/wd:Response_Data/wd:Account_Posting_Rule_Set/wd:Account_Posting_Rule_Set_Data/wd:Account_Posting_Rule_Data">
                <xsl:variable name="APR_Name">
                    <xsl:value-of select="../../wd:Account_Posting_Rule_Set_Reference/@wd:Descriptor"/>
                </xsl:variable>
                <xsl:variable name="wid">
                    <xsl:value-of select="../../wd:Account_Posting_Rule_Set_Reference/wd:ID[@wd:type = 'WID']"/>
                </xsl:variable>
                
                <!--                 <xsl:if test="wd:Posting_Rule_Type_Reference[wd:ID = 'SPEND']"> -->
                
                <xsl:if test="wd:Posting_Rule_Type_Reference[wd:ID[@wd:type='Account_Posting_Rule_Type_ID'] = 'SPEND']"> 
                    
                    <xsl:variable name="aprSpendCategoryID" select="wd:Posting_Rule_Condition_Reference_Data/wd:Posting_Rule_Condition_Value_Group_Reference_Data/wd:Account_Posting_Rule_Condition_Value_Reference/wd:ID[@wd:type='Spend_Category_ID']"/>
                    <xsl:variable name="aprSpendCategoryHierarchyID" select="wd:Posting_Rule_Condition_Reference_Data/wd:Posting_Rule_Condition_Value_Group_Reference_Data/wd:Account_Posting_Rule_Condition_Value_Reference/wd:ID[@wd:type='Resource_Category_Hierarchy_ID']"/>
                    
                    <xsl:variable name="missingSpendCategories" select="$distinctSpendCategories[not(. = $aprSpendCategoryID)]"/>
                    <xsl:variable name="missingSpendHierarchies" select="$distinctSpendHierarchies[not(. = $aprSpendCategoryHierarchyID)]"/>
                    
                    <xsl:variable name="spendHierarchiesIncluded" select="$distinctSpendHierarchies[(. = $aprSpendCategoryHierarchyID)]"/>
                    
                    <!-- Define the spend categories from hierarchies that ARE included in the APR -->
                    <xsl:variable name="hierarchySpendCategories" select="/root/wd:Response_Data/wd:Report_Entry[wd:Spend_Category_Hierarchies[wd:ID = $spendHierarchiesIncluded]]/wd:Spend_Category[wd:ID[@wd:type='Spend_Category_ID']= $distinctSpendCategories]/wd:ID[@wd:type='Spend_Category_ID']"/>
                    <!-- Find the remaining missing spend categories -->
                    <!-- <xsl:variable name="missingSpendAndHierarchy" select="$missingSpendCategories[not(. = $hierarchySpendCategories)]"/> -->
                    
                    <xsl:variable name="missingSpendAndHierarchy" select="$missingSpendCategories[not(. = $hierarchySpendCategories)]"/>
                    <!--                         <xsl:variable name="missingSpendAndHierarchyFinal" select="string-join($missingSpendCategories, $missingSpendAndHierarchy)"/> -->
                    
                    <!-- <xsl:if test="exists($missingSpendCategories) and exists($missingSpendHierarchies)"> -->
                    <xsl:if test="$missingSpendAndHierarchy!=''">
                        
                        
                        <xsl:variable name="widString" select="concat('wid: ', $wid)"/>
                        <xsl:variable name="detailsMessage">
                            
                            <xsl:value-of
                                select="concat('Spend Category (', string-join($missingSpendAndHierarchy, ', '), ')  has a usage of Expense but is not included in the Spend Account Posting Rule in the ', $doublequote, $APR_Name, $doublequote)"/>
                        </xsl:variable>
                        
                        <xsl:copy-of select="wd:addNode('EX-0054', $detailsMessage, $widString)"/>
                        
                    </xsl:if>
                </xsl:if>
            </xsl:for-each>
            
            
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
