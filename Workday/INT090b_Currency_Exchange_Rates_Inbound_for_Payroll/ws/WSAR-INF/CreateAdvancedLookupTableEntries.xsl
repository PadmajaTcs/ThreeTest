<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:wd="urn:com.workday/bsvc">
   
    <xsl:mode name="copy" streamable="no" on-no-match="deep-skip"/>
  
    <xsl:param name="p.api.version"/>
    <xsl:param name="p.advanced.table.wid"/>
    <xsl:param name="p.advanced.table.refid"/>
  	
	
	<xsl:template match="MsgData">
	         <wd:Put_Advanced_Lookup_Table_Request wd:version="{$p.api.version}">
            <wd:Advanced_Lookup_Table_Reference>
                <wd:ID wd:type="WID"><xsl:value-of select="$p.advanced.table.wid"/></wd:ID>
            </wd:Advanced_Lookup_Table_Reference>
              <wd:Advanced_Lookup_Table_Data>
                <wd:Advanced_Lookup_Table_ID><xsl:value-of select="$p.advanced.table.refid"/></wd:Advanced_Lookup_Table_ID>
                <wd:Lookup_Table_Name>Unhcr PY  V03 TABLE currency CONVERSION RATE NUM CODE</wd:Lookup_Table_Name>
                <wd:Comment><xsl:value-of select="concat('Updated by Integration via WebService ', current-dateTime())"/></wd:Comment>
                <wd:Lookup_Table_Category_Reference>
                    <wd:ID wd:type="Calculation_Category_Name">Compensation</wd:ID>
                </wd:Lookup_Table_Category_Reference>
                <wd:Lookup_Table_Category_Reference>
                    <wd:ID wd:type="Calculation_Category_Name">Payroll</wd:ID>
                </wd:Lookup_Table_Category_Reference>
                <!-- wd:Context_Instance_Display_Name_-_Read_Only>United States of America</wd:Context_Instance_Display_Name_-_Read_Only>
                <wd:Context_Instance_Reference>
                    <wd:ID wd:type="IID">bc33aa3152ec42d4995f4791a106ed09</wd:ID>
                </wd:Context_Instance_Reference -->
                <!-- wd:Search_Criteria_Display_Name_-_Read_Only>FTH V03 PROCESSING Conversion rate Code depending on the pay component processing</wd:Search_Criteria_Display_Name_-_Read_Only -->
                <wd:Numeric_Search_Criteria_ID_Reference>
                    <wd:ID wd:type="Conditional_Calculation_ID">FTH_V03_PROCESSING_Conversion_Rate_Code_CC</wd:ID>
                </wd:Numeric_Search_Criteria_ID_Reference>
                <wd:Country_Reference>
                    <wd:ID wd:type="ISO_3166-1_Alpha-2_Code">US</wd:ID>
                </wd:Country_Reference>

                <wd:Column_Data>
                    <wd:Order>a</wd:Order>
                    <wd:Column_Name>Conversion Rate</wd:Column_Name>
                    <wd:Display_On_Page>true</wd:Display_On_Page>
                </wd:Column_Data>
                   <wd:Snapshots_In_Use/>
                   <xsl:for-each-group select="Transaction" group-by="EFFDT">                                            
                         <wd:Snapshot_Data>
		                     <wd:Effective_Date><xsl:value-of select="current-grouping-key()"/></wd:Effective_Date>
                             <!-- wd:Row_Data>
                                 <wd:EffDt><xsl:value-of select="current-grouping-key()"/></wd:EffDt>
                                 <wd:Report_Field_Search_Value_Display_Name_-_Read_Only>Conversion Rate</wd:Report_Field_Search_Value_Display_Name_-_Read_Only>
                                 <wd:Numeric_Search_Value>840</wd:Numeric_Search_Value>
                                 <wd:Default>false</wd:Default>
                                 <wd:Lookup_Return_Amount_a>1</wd:Lookup_Return_Amount_a>
                                 <wd:Lookup_Table_Row_Instance><xsl:value-of select="concat('USD','_',current-grouping-key())"/></wd:Lookup_Table_Row_Instance>
                             </wd:Row_Data -->
		                     <xsl:for-each select="current-group()">
                                <wd:Row_Data>
                                   <wd:EffDt><xsl:value-of select="current-grouping-key()"/></wd:EffDt>
                                   <wd:Report_Field_Search_Value_Display_Name_-_Read_Only>Conversion Rate</wd:Report_Field_Search_Value_Display_Name_-_Read_Only>
                                   <wd:Numeric_Search_Value><xsl:value-of select="TO_CUR"/></wd:Numeric_Search_Value>
                                   <wd:Default>false</wd:Default>
                                   <wd:Lookup_Return_Amount_a><xsl:value-of select="RATE"/></wd:Lookup_Return_Amount_a>
                                   <wd:Lookup_Table_Row_Instance><xsl:value-of select="ROW"/></wd:Lookup_Table_Row_Instance>
                                </wd:Row_Data>		              
                             </xsl:for-each>
                         </wd:Snapshot_Data>
                   </xsl:for-each-group>
                
               </wd:Advanced_Lookup_Table_Data>
            </wd:Put_Advanced_Lookup_Table_Request>
	</xsl:template>
		
</xsl:stylesheet>