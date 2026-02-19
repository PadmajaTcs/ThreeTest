<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/">
        <root>
            <xsl:apply-templates/>
            
        </root>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Data | wd:Sequence_Generator_Data | wd:Business_Process_Definition_Data | wd:Attachment_Data 
        | wd:Cloud_Collection_Data | wd:Template_Model_Data | wd:Custom_Object_Data | wd:Custom_Object | wd:Condition_Rule_Data | wd:x509_Public_Key_Data        
        | wd:Domain_Security_Policy_Data | wd:Integration_Enumeration_Definition_Data | wd:XSLT_Attachment_Transformation_Data | wd:Document_Tag_Data 
        | wd:Custom_Business_Form_Layout_Data | wd:Custom_Object_Validation_for_OX_Data | wd:Business_Process_Security_Policy_Data
        | wd:Custom_Business_Form_Report_Design_Translation_Attachment_Data | wd:Custom_Business_Form_Report_Design_Attachment_Data | wd:Analytic_Indicator_Data | wd:Analytics_Data_Source_Data | wd:Dataset_Data">
        <item>
            <xsl:apply-templates/>
        </item>
    </xsl:template>
    
    
    <xsl:template match="wd:Integration_System_User_Data">
        <xsl:variable name="cp" select="copy-of()/wd:User_Name"/>
        <item>
            <id><xsl:value-of select="$cp"/></id>
            <name><xsl:value-of select="$cp"/></name>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Document_Builder_Data">
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <id><xsl:value-of select="$cp/wd:Document_Builder_Name"/></id>
            <name><xsl:value-of select="$cp/wd:Document_Builder_Name"/></name>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Report_Tag_Data">
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <id><xsl:value-of select="$cp/wd:Code"/></id>
            <name><xsl:value-of select="$cp/wd:Name"/></name>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Object_Rule_Data">
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Object_Rule_Data" mode="in-memory">     
    		<item>
    			<id><xsl:value-of select="wd:ID"/></id>
    		    <name><xsl:value-of select="wd:Description"/></name>
    		</item>
    </xsl:template>
    
    
    
    <xsl:template match="wd:Name | wd:Custom_Object_Name | wd:Rule_Description | wd:Description | wd:Filename | wd:Validation_Name">
    <name><xsl:value-of select="."/></name>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Object_Alias | wd:Condition_Rule_ID | wd:x509_Public_Key_ID | wd:Validation_ID">
    <id><xsl:value-of select="."/></id>
    </xsl:template>
    
    <xsl:template match="wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type']">
        <name><xsl:value-of select="."/></name>
    </xsl:template>
    
    <xsl:template match="wd:Business_Process_Type_Reference/wd:ID[@wd:type='WID']">
        <id><xsl:value-of select="."/></id>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Security_Segment_Data">
      
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <name><xsl:value-of select="$cp/wd:Name"/></name>
            <id><xsl:value-of select="$cp/wd:ID"/></id>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Security_Group__Unconstrained__Data">
        <item>
            <name><xsl:value-of select="wd:Name"/></name>
            <id><xsl:value-of select="@wd:ID"/></id>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Segment-Based_Security_Group_Data">
        <item>
            <name><xsl:value-of select="wd:Name"/></name>
            <id><xsl:value-of select="@wd:Tenant_Security_Group_ID"/></id>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Calculated_Field_Data">
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <name><xsl:value-of select="$cp/wd:Name"/></name>
            <id><xsl:value-of select="$cp/wd:Calculated_Field_Reference_ID"/></id>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:PGP_Public_Key_Data">
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <name><xsl:value-of select="$cp/wd:Name"/></name>
            <id><xsl:value-of select="$cp/wd:PGP_Public_Key_ID"/></id>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Integration_Service_Data | wd:Tenanted_Report_Definition_Data | wd:Tenanted_Report_Definition_Base_Data">
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <name><xsl:value-of select="$cp/wd:Name"/></name>
            <id><xsl:value-of select="$cp/wd:Name"/></id>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Name | wd:User_Name | wd:Sequence_Name | wd:Business_Process_Definition_Name | wd:FileName 
        | wd:Cloud_Collection_Name | wd:Template_Model_Name 
        | wd:Domain_Security_Policy_Name | wd:Integration_Enumeration_Definition_Name | wd:XSLT_Attachment_Transformation_Name | wd:Document_Tag_Name 
        | wd:Custom_Integration_Service_Name | wd:Tenanted_Report_Definition_Name | wd:Report_Tag_Name | wd:Custom_Business_Form_Layout_Name 
        | wd:Custom_Business_Form_Report_Design_Translation_Attachment_Name | wd:Custom_Business_Form_Report_Design_Attachment_Name | wd:Analytic_Indicator_Name | wd:Domain_Name">
        <name><xsl:value-of select="."/></name>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_ID | wd:Integration_System_Reference/wd:ID | wd:Sequence_ID | wd:Business_Process_Definition_ID | wd:File_ID 
        | wd:Cloud_Collection_ID | wd:Template_Model_ID  
        | wd:Domain_Security_Policy_ID | wd:Integration_Enumeration_Definition_ID | wd:XSLT_Attachment_Transformation_ID | wd:Document_Tag_ID 
        | wd:Custom_Integration_Service_ID | wd:Tenanted_Report_Definition_ID | wd:Report_Tag_ID | wd:Custom_Business_Form_Layout_ID 
        | wd:Custom_Business_Form_Report_Design_Translation_Attachment_ID | wd:Custom_Business_Form_Report_Design_Attachment_ID | wd:Analytic_Indicator_ID | wd:Domain_Reference/wd:ID | wd:Dataset_ID">
        <id><xsl:value-of select="."/></id>
    </xsl:template>
    
</xsl:stylesheet>