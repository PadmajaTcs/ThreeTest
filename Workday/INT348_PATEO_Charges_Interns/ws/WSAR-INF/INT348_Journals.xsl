<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:r1="urn:com.workday.report/Demo_Report_-_Interns"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:this="urn:this"
    exclude-result-prefixes="xs this tv is wd r1" version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:param name="currentDate"/>
    <xsl:param name="ia.JournalSource"/>
    <xsl:param name="ia.LivingAllowance"/>
    <xsl:param name="ia.LunchAllowance"/>
    <xsl:param name="ia.Insurance"/>
     <xsl:param name="ia.ClearingAccount"/>
      <xsl:param name="ia.SpendCategory"/>
    
    
    <xsl:template match="r1:Report_Data">
        <File>
            <xsl:for-each select="r1:Report_Entry">
                <xsl:apply-templates select="."/>
            </xsl:for-each>
        </File>
    </xsl:template>
    
    <xsl:template match="r1:Report_Entry">
        
        <xsl:variable name="days" select="number(r1:CF_TT_CRI_Scheduled_days_since_Most_Recent_Hire_date_to_Contract_End_Date)"/>
        <xsl:variable name="living_allowance" select="number(r1:Worker_Additional_Data_group/r1:livingAllowance) * $days"/>
        <xsl:variable name="living_allowance_disbursed" select="number(r1:Worker_Additional_Data_group/r1:livingAllowance_Disbursed) * $days"/>
        <xsl:variable name="lunch_allowance" select="number(r1:Worker_Additional_Data_group/r1:lunchAllowance) * $days"/>
        <xsl:variable name="insurance" select="number(r1:Worker_Additional_Data_group/r1:insurance) * $days"/>
        
        <xsl:variable name="valid_living_allowance" select="if (not(string($living_allowance)='NaN')) then $living_allowance else 0"/>
        <xsl:variable name="valid_living_allowance_disbursed" select="if (not(string($living_allowance_disbursed)='NaN')) then $living_allowance_disbursed else 0"/>
        <xsl:variable name="valid_lunch_allowance" select="if (not(string($lunch_allowance)='NaN')) then $lunch_allowance else 0"/>
        <xsl:variable name="valid_insurance" select="if (not(string($insurance)='NaN')) then $insurance else 0"/>
        
        <xsl:variable name="allowances" select="$valid_living_allowance + $valid_living_allowance_disbursed + $valid_lunch_allowance + $valid_insurance"/>
        
        
        <ProcessJournals>
            
            <!--  Submit Journal  -->
            <xsl:if test="$allowances > 0">
            <wd:Submit_Accounting_Journal_Request xmlns:wd="urn:com.workday/bsvc" wd:Add_Only="true"
                wd:version="v41.2">
                <wd:Business_Process_Parameters>
                    <wd:Auto_Complete>true</wd:Auto_Complete>
                    <wd:Comment_Data>
                        <wd:Comment>
                            <xsl:text>Intern payment for |</xsl:text>
                            <xsl:value-of select="r1:Worker/@r1:Descriptor"/>
                            <xsl:text>| on </xsl:text>
                            <xsl:value-of select="$currentDate"/>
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
                            <xsl:value-of select="r1:Company_group/r1:Currency/r1:ID[@r1:type='Currency_ID']"/>
                        </wd:ID>
                    </wd:Currency_Reference>
                    <wd:Ledger_Type_Reference >                    
                        <wd:ID wd:type="Ledger_Type_ID">Actuals</wd:ID>
                    </wd:Ledger_Type_Reference>
                    <wd:Accounting_Date>
                        <xsl:value-of select="$currentDate"/>
                    </wd:Accounting_Date>
                    <wd:Journal_Source_Reference >                   
                        <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.JournalSource"/>
                        </wd:ID>
                    </wd:Journal_Source_Reference>
                    <wd:Journal_Entry_Memo>
                        <xsl:text>Intern payment for |</xsl:text>
                            <xsl:value-of select="r1:Worker/@r1:Descriptor"/>
                            <xsl:text>| on </xsl:text>
                            <xsl:value-of select="$currentDate"/>
                    </wd:Journal_Entry_Memo>
                    <wd:External_Reference_ID>
                        <xsl:value-of select="r1:Worker/r1:ID[@r1:type='Contingent_Worker_ID']"/>
                    </wd:External_Reference_ID>
                    
                    <!-- Debit Journal Line for Living Allowance -->
                    <xsl:if test="$valid_living_allowance > 0">
                    <wd:Journal_Entry_Line_Replacement_Data>
                        <wd:Ledger_Account_Reference >
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.LivingAllowance"/>
                            </wd:ID>
                        </wd:Ledger_Account_Reference>
                        <wd:Currency_Reference>                       
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="r1:Worker_Additional_Data_group/r1:livingAllowance/@r1:Currency_Code"/>
                            </wd:ID>
                        </wd:Currency_Reference>
                        <wd:Debit_Amount>
                            <xsl:value-of select="$valid_living_allowance"/>
                        </wd:Debit_Amount>
                        <wd:Credit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Credit_Amount>     
                        <wd:Ledger_Debit_Amount>
                            <xsl:value-of select="$valid_living_allowance"/>
                        </wd:Ledger_Debit_Amount>                  
                        <wd:Ledger_Credit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Ledger_Credit_Amount>   
                        <wd:Memo>
                            <xsl:text>Living Allowance</xsl:text>
                        </wd:Memo>
                        <xsl:for-each select="r1:Costing_Allocation_group/r1:All_Worktags/r1:ID[@r1:type = 'WID']">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="."/>
                                </wd:ID>
                            </wd:Worktags_Reference>
                        </xsl:for-each>
                        <wd:Worktags_Reference>
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.SpendCategory"/>
                            </wd:ID>
                        </wd:Worktags_Reference>
                    </wd:Journal_Entry_Line_Replacement_Data>
                    <!-- Credit Journal Line for Living Allowance -->
                    <wd:Journal_Entry_Line_Replacement_Data>
                        <wd:Ledger_Account_Reference >
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.ClearingAccount"/>
                            </wd:ID>
                        </wd:Ledger_Account_Reference>
                        <wd:Currency_Reference>                       
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="r1:Worker_Additional_Data_group/r1:livingAllowance/@r1:Currency_Code"/>
                            </wd:ID>
                        </wd:Currency_Reference>
                        <wd:Debit_Amount>
                            <xsl:text>0</xsl:text>  
                        </wd:Debit_Amount>
                        <wd:Credit_Amount>
                            <xsl:value-of select="$valid_living_allowance"/> 
                        </wd:Credit_Amount>     
                        <wd:Ledger_Debit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Ledger_Debit_Amount>                  
                        <wd:Ledger_Credit_Amount>
                            <xsl:value-of select="$valid_living_allowance"/>
                        </wd:Ledger_Credit_Amount>   
                        <wd:Memo>
                            <xsl:text>Living Allowance</xsl:text>
                        </wd:Memo>  
                        <wd:Worktags_Reference>
                            <wd:ID wd:type="Region_Reference_ID">
                                <xsl:value-of select="r1:Costing_Allocation_group/r1:All_Worktags/r1:ID[@r1:type='Region_Reference_ID']"/>
                            </wd:ID>
                        </wd:Worktags_Reference>
                    </wd:Journal_Entry_Line_Replacement_Data>
                    </xsl:if>
                    
                    <!-- Debit Journal Line for Lunch Allowance -->
                    <xsl:if test="$valid_lunch_allowance > 0">
                    <wd:Journal_Entry_Line_Replacement_Data>
                        <wd:Ledger_Account_Reference >
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.LunchAllowance"/>
                            </wd:ID>
                        </wd:Ledger_Account_Reference>
                        <wd:Currency_Reference>                       
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="r1:Worker_Additional_Data_group/r1:lunchAllowance/@r1:Currency_Code"/>
                            </wd:ID>
                        </wd:Currency_Reference>
                        <wd:Debit_Amount>
                            <xsl:value-of select="$valid_lunch_allowance"/>
                        </wd:Debit_Amount>
                        <wd:Credit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Credit_Amount>     
                        <wd:Ledger_Debit_Amount>
                            <xsl:value-of select="$valid_lunch_allowance"/>
                        </wd:Ledger_Debit_Amount>                  
                        <wd:Ledger_Credit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Ledger_Credit_Amount>   
                        <wd:Memo>
                            <xsl:text>Lunch Allowance</xsl:text>
                        </wd:Memo>
                        <xsl:for-each select="r1:Costing_Allocation_group/r1:All_Worktags/r1:ID[@r1:type = 'WID']">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="."/>
                                </wd:ID>
                            </wd:Worktags_Reference>
                        </xsl:for-each>
                        <wd:Worktags_Reference>
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.SpendCategory"/>
                            </wd:ID>
                        </wd:Worktags_Reference>
                    </wd:Journal_Entry_Line_Replacement_Data>
                    <!-- Credit Journal Line for Lunch Allowance -->
                    <wd:Journal_Entry_Line_Replacement_Data>
                        <wd:Ledger_Account_Reference >
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.ClearingAccount"/>
                            </wd:ID>
                        </wd:Ledger_Account_Reference>
                        <wd:Currency_Reference>                       
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="r1:Worker_Additional_Data_group/r1:lunchAllowance/@r1:Currency_Code"/>
                            </wd:ID>
                        </wd:Currency_Reference>
                        <wd:Debit_Amount>
                            <xsl:text>0</xsl:text>  
                        </wd:Debit_Amount>
                        <wd:Credit_Amount>
                            <xsl:value-of select="$valid_lunch_allowance"/>
                        </wd:Credit_Amount>     
                        <wd:Ledger_Debit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Ledger_Debit_Amount>                  
                        <wd:Ledger_Credit_Amount>
                            <xsl:value-of select="$valid_lunch_allowance"/>
                        </wd:Ledger_Credit_Amount>   
                        <wd:Memo>
                            <xsl:text>Lunch Allowance</xsl:text>
                        </wd:Memo>    
                        <wd:Worktags_Reference>
                            <wd:ID wd:type="Region_Reference_ID">
                                <xsl:value-of select="r1:Costing_Allocation_group/r1:All_Worktags/r1:ID[@r1:type='Region_Reference_ID']"/>
                            </wd:ID>
                        </wd:Worktags_Reference>
                    </wd:Journal_Entry_Line_Replacement_Data>
                    </xsl:if>
                    
                    <!-- Debit Journal Line for Insurance -->
                    <xsl:if test="$valid_insurance > 0">
                    <wd:Journal_Entry_Line_Replacement_Data>
                        <wd:Ledger_Account_Reference >
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.Insurance"/>
                            </wd:ID>
                        </wd:Ledger_Account_Reference>
                        <wd:Currency_Reference>                       
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="r1:Worker_Additional_Data_group/r1:insurance/@r1:Currency_Code"/>
                            </wd:ID>
                        </wd:Currency_Reference>
                        <wd:Debit_Amount>
                            <xsl:value-of select="$valid_insurance"/>
                        </wd:Debit_Amount>
                        <wd:Credit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Credit_Amount>     
                        <wd:Ledger_Debit_Amount>
                            <xsl:value-of select="$valid_insurance"/>
                        </wd:Ledger_Debit_Amount>                  
                        <wd:Ledger_Credit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Ledger_Credit_Amount>   
                        <wd:Memo>
                            <xsl:text>Insurance</xsl:text>
                        </wd:Memo>
                        <xsl:for-each select="r1:Costing_Allocation_group/r1:All_Worktags/r1:ID[@r1:type = 'WID']">
                            <wd:Worktags_Reference>
                                <wd:ID wd:type="WID">
                                    <xsl:value-of select="."/>
                                </wd:ID>>
                            </wd:Worktags_Reference>
                        </xsl:for-each>
                        <wd:Worktags_Reference>
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.SpendCategory"/>
                            </wd:ID>
                        </wd:Worktags_Reference>
                    </wd:Journal_Entry_Line_Replacement_Data>
                    <!-- Credit Journal Line for Insurance -->
                    <wd:Journal_Entry_Line_Replacement_Data>
                        <wd:Ledger_Account_Reference >
                            <wd:ID wd:type="WID">
                            <xsl:value-of select="$ia.ClearingAccount"/>
                            </wd:ID>
                        </wd:Ledger_Account_Reference>
                        <wd:Currency_Reference>                       
                            <wd:ID wd:type="Currency_ID">
                                <xsl:value-of select="r1:Worker_Additional_Data_group/r1:insurance/@r1:Currency_Code"/>
                            </wd:ID>
                        </wd:Currency_Reference>
                        <wd:Debit_Amount>
                            <xsl:text>0</xsl:text>  
                        </wd:Debit_Amount>
                        <wd:Credit_Amount>
                            <xsl:value-of select="$valid_insurance"/>
                        </wd:Credit_Amount>     
                        <wd:Ledger_Debit_Amount>
                            <xsl:text>0</xsl:text>
                        </wd:Ledger_Debit_Amount>                  
                        <wd:Ledger_Credit_Amount>
                            <xsl:value-of select="$valid_insurance"/>
                        </wd:Ledger_Credit_Amount>   
                        <wd:Memo>
                            <xsl:text>Insurance</xsl:text>
                        </wd:Memo>     
                        <wd:Worktags_Reference>
                            <wd:ID wd:type="Region_Reference_ID">
                                <xsl:value-of select="r1:Costing_Allocation_group/r1:All_Worktags/r1:ID[@r1:type='Region_Reference_ID']"/>
                            </wd:ID>
                        </wd:Worktags_Reference>
                    </wd:Journal_Entry_Line_Replacement_Data>
                    </xsl:if>
                </wd:Accounting_Journal_Data>
            </wd:Submit_Accounting_Journal_Request> 
            </xsl:if>
        </ProcessJournals>
    </xsl:template>
</xsl:stylesheet>
