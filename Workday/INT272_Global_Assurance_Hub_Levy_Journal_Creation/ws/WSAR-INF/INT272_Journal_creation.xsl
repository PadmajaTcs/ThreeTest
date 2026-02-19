<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
    
    <xsl:output indent="yes" method="xml"/>

    <xsl:param name="attr.ws.version"/>
    <xsl:param name="attr.journal.source"/>
    <xsl:param name="attr.Ledger"/>
    <xsl:param name="attr.CreditAcc"/>
    <xsl:param name="attr.account.set"/>
    <xsl:param name="attr.CostCenter"/>
     <xsl:param name="attr.Fund"/>
      <xsl:param name="attr.StrategicPriority"/>
  <xsl:param name="attr.RevCategory"/> 
   
   
    
    
    
  
    
    
    <xsl:template match="/">
    
	<xsl:variable name="Part" select="/wd:Report_Data/wd:Report_Entry"/>
      
 
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
                <wd:Submit_Accounting_Journal_Request xmlns:wd="urn:com.workday/bsvc"
                    wd:Add_Only="true" wd:version="{$attr.ws.version}">
                    <wd:Business_Process_Parameters>
                        <wd:Auto_Complete>true</wd:Auto_Complete>                        
                    </wd:Business_Process_Parameters>
                    <wd:Accounting_Journal_Data>
                        <wd:Accounting_Journal_ID>
                            <xsl:value-of select="/wd:Report_Data/wd:Report_Entry[1]/wd:GAH_Journal_ID[1]"/>
                        </wd:Accounting_Journal_ID>
                        <wd:Submit>true</wd:Submit>
                        <wd:Locked_in_Workday>false</wd:Locked_in_Workday>
                        <wd:Journal_Number>
                            <xsl:value-of select="/wd:Report_Data/wd:Report_Entry[1]/wd:GAH_Journal_ID[1]"/>
                        </wd:Journal_Number>
                        <wd:Company_Reference>
                            <wd:ID wd:type="Company_Reference_ID">
                                <xsl:value-of select="/wd:Report_Data/wd:Report_Entry[1]/wd:Company[1]/wd:ID[@wd:type='Company_Reference_ID']"/>
                            </wd:ID>
                        </wd:Company_Reference>
                        <wd:Currency_Reference>
                            <wd:ID wd:type="Currency_ID"><xsl:value-of select="/wd:Report_Data/wd:Report_Entry[1]/wd:Currency[1]/wd:ID[@wd:type='Currency_ID']"/></wd:ID>
                        </wd:Currency_Reference>
                        <wd:Ledger_Type_Reference>
                            <wd:ID wd:type="Ledger_Type_ID"><xsl:value-of select="$attr.Ledger"/></wd:ID>
                        </wd:Ledger_Type_Reference>
                        <xsl:variable name="date" select="/wd:Report_Data/wd:Report_Entry[1]/wd:GAH_Accounting_Date[1]"/>
						<xsl:variable name="formatteddate" select="format-date($date,'[Y0001]-[M01]-[D01]')"/>
                        <wd:Accounting_Date>
                            <xsl:value-of select="$formatteddate"/>
                        </wd:Accounting_Date>
                        <wd:Journal_Source_Reference>
                            <wd:ID wd:type="Journal_Source_ID">
                                <xsl:value-of select="$attr.journal.source"/>
                            </wd:ID>
                        </wd:Journal_Source_Reference>
                        <wd:Record_Quantity>false</wd:Record_Quantity>                       
                        <wd:Adjustment_Journal>false</wd:Adjustment_Journal>
                        <wd:Include_Tax_Lines>false</wd:Include_Tax_Lines>
                        <wd:Create_Reversal>false</wd:Create_Reversal>
                        <wd:Currency_Rate_Type_Reference>
                            <wd:ID wd:type="Currency_Rate_Type_ID">Current</wd:ID>
                        </wd:Currency_Rate_Type_Reference>
                        <wd:Journal_Entry_Memo><xsl:value-of select="concat(/wd:Report_Data/wd:Report_Entry[1]/wd:Requisition_for_Requisition_Line/wd:ID[@wd:type='Requisition_Number'],'-',/wd:Report_Data/wd:Report_Entry[1]/wd:GAH_Amount_Change_Event[1])"/></wd:Journal_Entry_Memo>
                  
                   <xsl:for-each select="$Part">
                   <xsl:variable name="bdate" select="wd:Budget_Date"/>
<xsl:variable name="formatteddate2" select="format-date($bdate,'[Y0001]-[M01]-[D01]')"/>
   
   <xsl:variable name="amount" select="wd:GAH_Base_Amount"/>
        <xsl:variable name="percentage" select="wd:GAH__"/>
        <xsl:variable name="result" select="($amount * $percentage) div 100"/>
        <xsl:variable name="formattedResult" select="format-number($result, '0.00')"/>
                       <!-- Credit Line -->
                                <wd:Journal_Entry_Line_Replacement_Data>
                                    <wd:Line_Company_Reference>
                                        <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="wd:Company/wd:ID[@wd:type='Company_Reference_ID']"/></wd:ID>
                                    </wd:Line_Company_Reference>
                                    <wd:Ledger_Account_Reference>
                                        <wd:ID wd:type="Ledger_Account_ID"
                                            wd:parent_type="Account_Set_ID"
                                            wd:parent_id="{$attr.account.set}"><xsl:value-of select="$attr.CreditAcc"/></wd:ID>
                                    </wd:Ledger_Account_Reference>
                                    <wd:Budget_Date><xsl:value-of select="$formatteddate2"/></wd:Budget_Date>
                                   
                                            <wd:Debit_Amount><xsl:value-of select="0.00"/></wd:Debit_Amount>
                                            <wd:Credit_Amount><xsl:value-of select="$formattedResult"/></wd:Credit_Amount>
                                       
                                    
                                    <wd:Currency_Reference>
                                        <wd:ID wd:type="Currency_ID"><xsl:value-of select="wd:Currency/wd:ID[@wd:type='Currency_ID']"/></wd:ID>
                                    </wd:Currency_Reference>
                                    <wd:Currency_Rate>1</wd:Currency_Rate>
                                    
                                    
                                            <wd:Ledger_Debit_Amount><xsl:value-of select="0.00"/></wd:Ledger_Debit_Amount>
                                            <wd:Ledger_Credit_Amount><xsl:value-of select="$formattedResult"/></wd:Ledger_Credit_Amount>
                                      
                                    <xsl:if test="$attr.CostCenter != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Cost_Center_Reference_ID"><xsl:value-of select="$attr.CostCenter"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                    <xsl:if test="$attr.Fund != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Fund_ID"><xsl:value-of select="$attr.Fund"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                    <xsl:if test="$attr.StrategicPriority != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Custom_Organization_Reference_ID"><xsl:value-of select="$attr.StrategicPriority"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>                                 
                                    <xsl:if test="wd:Region/wd:ID[@wd:type='Region_Reference_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Region_Reference_ID"><xsl:value-of select="wd:Region/wd:ID[@wd:type='Region_Reference_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                    <xsl:if test="$attr.RevCategory != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Revenue_Category_ID"><xsl:value-of select="$attr.RevCategory"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                               
                                </wd:Journal_Entry_Line_Replacement_Data>
                           
                            <!-- Debit Line -->
                                <wd:Journal_Entry_Line_Replacement_Data>
                                    <wd:Line_Company_Reference>
                                        <wd:ID wd:type="Company_Reference_ID"><xsl:value-of select="wd:Company/wd:ID[@wd:type='Company_Reference_ID']"/></wd:ID>
                                    </wd:Line_Company_Reference>
                                    <wd:Ledger_Account_Reference>
                                        <wd:ID wd:type="Ledger_Account_ID"
                                            wd:parent_type="Account_Set_ID"
                                            wd:parent_id="{$attr.account.set}"><xsl:value-of select="wd:Ledger_account"/></wd:ID>
                                    </wd:Ledger_Account_Reference>
                                     <wd:Budget_Date><xsl:value-of select="$formatteddate2"/></wd:Budget_Date>
                                   
                                            <wd:Debit_Amount><xsl:value-of select="$formattedResult"/></wd:Debit_Amount>
                                            <wd:Credit_Amount><xsl:value-of select="0.00"/></wd:Credit_Amount>
                                       
                                    
                                    <wd:Currency_Reference>
                                        <wd:ID wd:type="Currency_ID"><xsl:value-of select="wd:Currency/wd:ID[@wd:type='Currency_ID']"/></wd:ID>
                                    </wd:Currency_Reference>
                                    <wd:Currency_Rate>1</wd:Currency_Rate>
                                    
                                    
                                            <wd:Ledger_Debit_Amount><xsl:value-of select="$formattedResult"/></wd:Ledger_Debit_Amount>
                                            <wd:Ledger_Credit_Amount><xsl:value-of select="0.00"/></wd:Ledger_Credit_Amount>
                                      
                                                                        
                                    <xsl:if test="wd:Workplan_Task/wd:ID[@wd:type='Custom_Organization_Reference_ID'] != ''">
                                        <wd:Worktags_Reference>
                                            <wd:ID wd:type="Custom_Organization_Reference_ID"><xsl:value-of select="wd:Workplan_Task/wd:ID[@wd:type='Custom_Organization_Reference_ID']"/></wd:ID>
                                        </wd:Worktags_Reference>
                                    </xsl:if>
                                    <xsl:if test="wd:Grant/wd:ID[@wd:type='Grant_ID'] != ''">
                                        <wd:Worktags_Reference>
                                            <wd:ID wd:type="Grant_ID"><xsl:value-of select="wd:Grant/wd:ID[@wd:type='Grant_ID']"/></wd:ID>
                                        </wd:Worktags_Reference>
                                    </xsl:if>
                                    <xsl:if test="wd:Fund/wd:ID[@wd:type='Fund_ID'] != ''">
                                        <wd:Worktags_Reference>
                                            <wd:ID wd:type="Fund_ID"><xsl:value-of select="wd:Fund/wd:ID[@wd:type='Fund_ID']"/></wd:ID>
                                        </wd:Worktags_Reference>
                                    </xsl:if>
                                    <xsl:if test="wd:Location/wd:ID[@wd:type='Location_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Location_ID"><xsl:value-of select="wd:Location/wd:ID[@wd:type='Location_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                     <xsl:if test="wd:Cost_Center/wd:ID[@wd:type='Cost_Center_Reference_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Cost_Center_Reference_ID"><xsl:value-of select="wd:Cost_Center/wd:ID[@wd:type='Cost_Center_Reference_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                     <xsl:if test="wd:Purpose_Code/wd:ID[@wd:type='Custom_Worktag_3_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Custom_Worktag_3_ID"><xsl:value-of select="wd:Purpose_Code/wd:ID[@wd:type='Custom_Worktag_3_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                     <xsl:if test="wd:Project/wd:ID[@wd:type='Project_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Project_ID"><xsl:value-of select="wd:Project/wd:ID[@wd:type='Project_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                    <xsl:if test="wd:TopTask/wd:ID[@wd:type='Custom_Organization_Reference_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Custom_Organization_Reference_ID"><xsl:value-of select="wd:TopTask/wd:ID[@wd:type='Custom_Organization_Reference_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                       <xsl:if test="wd:Region/wd:ID[@wd:type='Region_Reference_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Region_Reference_ID"><xsl:value-of select="wd:Region/wd:ID[@wd:type='Region_Reference_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                     <xsl:if test="wd:Spend_Category/wd:ID[@wd:type='Spend_Category_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Spend_Category_ID"><xsl:value-of select="wd:Spend_Category/wd:ID[@wd:type='Spend_Category_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                    <xsl:if test="wd:Minor_Spend_Category/wd:ID[@wd:type='Custom_Worktag_09_ID'] != ''">
                                    	<wd:Worktags_Reference>
                                    		<wd:ID wd:type="Custom_Worktag_09_ID"><xsl:value-of select="wd:Minor_Spend_Category/wd:ID[@wd:type='Custom_Worktag_09_ID']"/></wd:ID>
                                    	</wd:Worktags_Reference>
                                    </xsl:if>
                                </wd:Journal_Entry_Line_Replacement_Data>
                        </xsl:for-each>
                    </wd:Accounting_Journal_Data>
                </wd:Submit_Accounting_Journal_Request>
            </env:Body>
        </env:Envelope>
        
    </xsl:template>
</xsl:stylesheet>
