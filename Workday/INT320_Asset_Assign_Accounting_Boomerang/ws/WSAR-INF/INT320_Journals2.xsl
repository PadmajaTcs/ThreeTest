<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:r1="urn:com.workday.report/INT_EIB_Journal_Generation_Business_Assets_Assign_Accounting"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:this="urn:this"
    exclude-result-prefixes="xs this tv is wd r1" version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:param name="currentDate"/>
    
    
    <xsl:template match="r1:Report_Data">
        <File>
            <xsl:for-each select="r1:Report_Entry">
                <xsl:apply-templates select="."/>
            </xsl:for-each>
        </File>
    </xsl:template>
    
    <xsl:template match="r1:Report_Entry">
        
        <ProcessJournals>
            
            <!--  1. Submit Journals  -->
            
            <wd:Submit_Accounting_Journal_Request xmlns:wd="urn:com.workday/bsvc" wd:Add_Only="true"
                wd:version="v41.2">
                <wd:Business_Process_Parameters>
                    <wd:Auto_Complete>true</wd:Auto_Complete>
                    <wd:Comment_Data>
                        <wd:Comment>
                            <xsl:value-of select="r1:Journal_Memo"/>
                        </wd:Comment>
                    </wd:Comment_Data>
                </wd:Business_Process_Parameters>
                <wd:Accounting_Journal_Data>                               
                    <wd:Submit>true</wd:Submit>                
                    <wd:Locked_in_Workday>true</wd:Locked_in_Workday>                
                    <wd:Company_Reference>                   
                        <wd:ID wd:type="Company_Reference_ID">
                            <xsl:value-of select="r1:Company/r1:ID[@r1:type='Company_Reference_ID']"/>
                        </wd:ID>
                    </wd:Company_Reference>
                    <wd:Currency_Reference>                    
                        <wd:ID wd:type="Currency_ID">
                            <xsl:value-of select="r1:Base_Currency/r1:ID[@r1:type='Currency_ID']"/>
                        </wd:ID>
                    </wd:Currency_Reference>
                    <wd:Ledger_Type_Reference >                    
                        <wd:ID wd:type="Ledger_Type_ID">
                            <xsl:value-of select="r1:Ledger"/>
                        </wd:ID>
                    </wd:Ledger_Type_Reference>
                    <wd:Accounting_Date>
                        <xsl:value-of select="$currentDate"/>
                    </wd:Accounting_Date>
                    <wd:Journal_Source_Reference >                   
                        <wd:ID wd:type="Journal_Source_ID">
                            <xsl:value-of select="r1:Journal_Source/r1:ID[@r1:type='Journal_Source_ID']"/>
                        </wd:ID>
                    </wd:Journal_Source_Reference>
                    <wd:Journal_Entry_Memo>
                        <xsl:value-of select="r1:Journal_Memo"/>
                    </wd:Journal_Entry_Memo>
                    <!-- Create debit line-->
                    <wd:Journal_Entry_Line_Replacement_Data>
                        <wd:Ledger_Account_Reference >
                            <wd:ID wd:type="WID">
                                <xsl:value-of select="r1:Debit_Ledger_Account/r1:ID[@r1:type='WID']"/>
                            </wd:ID>
                        </wd:Ledger_Account_Reference>
                        <wd:Currency_Reference >                       
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="r1:Base_Currency/r1:ID[@r1:type='Currency_ID']"/>
                            </wd:ID>
                        </wd:Currency_Reference>  
                        <wd:Debit_Amount>
                            <xsl:value-of select="r1:Tx_Amount_Debit"/>
                        </wd:Debit_Amount>
                        <wd:Credit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Credit_Amount>     
                        <wd:Ledger_Debit_Amount>
                            <xsl:value-of select="r1:Tx_Amount_Debit"/>
                        </wd:Ledger_Debit_Amount>                  
                        <wd:Ledger_Credit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Ledger_Credit_Amount>   
                        <wd:Memo>
                            <xsl:value-of select="r1:Debit_Line_Memo/@r1:Descriptor"/>
                        </wd:Memo>
                        <!-- Output worktags -->  
                        <wd:Worktags_Reference>
                            <wd:ID wd:type="WID">
                                <xsl:value-of select="r1:Business_Asset_group/r1:Account_Posting_Rule_Dimension_for_APR/r1:ID[@r1:type='WID']"/>
                            </wd:ID>
                        </wd:Worktags_Reference>   
                        <xsl:if test="string-length(r1:Debit_Region/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Debit_Region/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference>     
                        </xsl:if>
                        <xsl:if test="string-length(r1:Debit_Cost_Center/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Debit_Cost_Center/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference> 
                        </xsl:if>
                        <xsl:if test="string-length(r1:Debit_Project/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Debit_Project/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference> 
                        </xsl:if>
                        <xsl:if test="string-length(r1:Debit_Worktplan_task/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Debit_Worktplan_task/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference> 
                        </xsl:if>
                        <xsl:if test="string-length(r1:Debit_Strategic_Output/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Debit_Strategic_Output/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference> 
                        </xsl:if>
                        <xsl:if test="string-length(r1:Debit_Grant/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Debit_Grant/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference> 
                        </xsl:if>
                        <xsl:if test="string-length(r1:Debit_Fund/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Debit_Fund/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference> 
                        </xsl:if>
                    </wd:Journal_Entry_Line_Replacement_Data>
                    <!-- Create credit line-->
                    <wd:Journal_Entry_Line_Replacement_Data>
                        <wd:Ledger_Account_Reference >
                            <wd:ID wd:type="WID">
                                <xsl:value-of select="r1:Credit_Ledger_Account/r1:ID[@r1:type='WID']"/>
                            </wd:ID>
                        </wd:Ledger_Account_Reference>
                        <wd:Currency_Reference >                       
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="r1:Base_Currency/r1:ID[@r1:type='Currency_ID']"/>
                            </wd:ID>
                        </wd:Currency_Reference>  
                        <wd:Debit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Debit_Amount>
                        <wd:Credit_Amount>
                            <xsl:value-of select="r1:Tx_Amount_Credit"/>
                        </wd:Credit_Amount>     
                        <wd:Ledger_Debit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Ledger_Debit_Amount>                  
                        <wd:Ledger_Credit_Amount>
                            <xsl:value-of select="r1:Tx_Amount_Credit"/>
                        </wd:Ledger_Credit_Amount>  
                        <wd:Memo>
                            <xsl:value-of select="r1:Credit_Line_Memo/@r1:Descriptor"/>
                        </wd:Memo>
                        <!-- Output worktags -->
                        <wd:Worktags_Reference>
                            <wd:ID wd:type="WID">
                                <xsl:value-of select="r1:Business_Asset_group/r1:Account_Posting_Rule_Dimension_for_APR/r1:ID[@r1:type='WID']"/>
                            </wd:ID>
                        </wd:Worktags_Reference>  
                        <xsl:if test="string-length(r1:Credit_Region/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Credit_Region/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference>  
                        </xsl:if>
                        <xsl:if test="string-length(r1:Credit_Cost_Center/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Credit_Cost_Center/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference> 
                        </xsl:if>
                        <xsl:if test="string-length(r1:Credit_Fund/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Credit_Fund/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference>  
                        </xsl:if>
                        <xsl:if test="string-length(r1:Credit_Grant/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Credit_Grant/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference>   
                        </xsl:if>
                        <xsl:if test="string-length(r1:Credit_Strategic_Output/r1:ID[@r1:type='WID']) > 0">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="r1:Credit_Strategic_Output/r1:ID[@r1:type='WID']"/>
                                </wd:ID>
                            </wd:Worktags_Reference>  
                        </xsl:if>
                    </wd:Journal_Entry_Line_Replacement_Data>                   
                </wd:Accounting_Journal_Data>
            </wd:Submit_Accounting_Journal_Request> 
        </ProcessJournals>
    </xsl:template>
</xsl:stylesheet>
