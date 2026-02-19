<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="this/xslt"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/">
        <root>
            <xsl:apply-templates/>
            
        </root>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Data | wd:Sequence_Generator_Data | wd:Business_Process_Definition_Data | wd:Attachment_Data  | wd:Time_Off_Data | wd:Time_Off_Type_Data
        | wd:Cloud_Collection_Data | wd:Template_Model_Data | wd:Custom_Object_Data | wd:Custom_Object | wd:Condition_Rule_Data | wd:x509_Public_Key_Data      
        | wd:Domain_Security_Policy_Data | wd:Security_Subpolicy_Data | wd:Integration_Enumeration_Definition_Data | wd:XSLT_Attachment_Transformation_Data | wd:Document_Tag_Data 
        | wd:Custom_Business_Form_Layout_Data | wd:Document_Data | wd:Text_Block_Rule_Data | wd:Custom_Object_Validation_for_OX_Data  | wd:Leave_Family_Data | wd:Leave_Type_Data 
        | wd:Custom_Business_Form_Report_Design_Translation_Attachment_Data | wd:Custom_Business_Form_Report_Design_Attachment_Data | wd:Analytic_Indicator_Data | wd:Analytics_Data_Source_Data | wd:Dataset_Data">
        <item>
            <xsl:apply-templates/>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Text_Block_Data">
    	 <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <id><xsl:value-of select="$cp/wd:ID"/></id>
            <name><xsl:value-of select="$cp/wd:Text_Block_Name"/></name>
        </item>
        <xsl:if test="starts-with($cp/wd:ID,'TEXT_BLOCK')">
            <xsl:value-of select="this:checkID('Text_Block_ID','Text Block',$cp/wd:ID)"/>
        </xsl:if>
    </xsl:template>
    
    <xsl:template match="wd:Lookup_Calculation_Data | wd:Time_Off_Plan_Data | wd:Accrual_Data">
        <xsl:variable name="cp" select="copy-of()"/>
        <xsl:variable name="id" select="$cp/wd:ID | $cp/wd:Reference_ID | $cp/wd:Code"/>
        <item>
            <id><xsl:value-of select="$id"/></id>
            <name><xsl:value-of select="$cp/wd:Calculation_Name | $cp/wd:Name"/></name>
        </item>
        <xsl:choose>
            <xsl:when test="starts-with($id,'LOOKUP_CALCULATION')">
                <xsl:value-of select="this:checkID('Lookup_Calculation_ID','Lookup Calculation',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'ABSENCE_PLAN-')">
                <xsl:value-of select="this:checkID('Absence_Plan_ID','Absence Plan',$id)"/>
            </xsl:when>
        </xsl:choose>
        
    </xsl:template>
    
    <xsl:template match="wd:Tax_Declaration_Definition_Data | wd:Tax_Declaration_Accumulation_Component_Data | wd:Tax_Declaration_Calculation_Component_Data | wd:Tax_Declaration_Text_Component_Data 
        | wd:Tax_Declaration_Numeric_Component_Data | wd:Tax_Declaration_Component_Category_Data | wd:Tax_Applicability_Data | wd:Tax_Recoverability_Data">
        <xsl:variable name="cp" select="copy-of()"/>
        <xsl:variable name="id" select="$cp/wd:ID | $cp/wd:Tax_Applicability_ID | $cp/wd:Tax_Declaration_Component_Category_ID | $cp/wd:Tax_Recoverability_Object_ID"/>
        <item>
            <id><xsl:value-of select="$id"/></id>
            <name><xsl:value-of select="$cp/wd:Tax_Declaration_Component_Name | $cp/wd:Tax_Applicability_Code | $cp/wd:Tax_Declaration_Component_Category_Name | $cp/wd:Tax_Recoverability_Name | $cp/wd:Tax_Declaration_Definition_Name"/></name>
        </item>
        <xsl:choose>
            <xsl:when test="starts-with($id,'TAX_DECLARATION_DEFINITION')">
                <xsl:value-of select="this:checkID('Tax_Declaration_Definition_ID','Tax Declaration Definition',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'TAX_DECLARATION_ACCUMULATION_COMPONENT')">
                <xsl:value-of select="this:checkID('Tax_Declaration_Component_ID','Tax Declaration Accumulation',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'TAX_DECLARATION_CALCULATION_COMPONENT')">
                <xsl:value-of select="this:checkID('Tax_Declaration_Component_ID','Tax Declaration Calculation',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'TAX_DECLARATION_TEXT_COMPONENT')">
                <xsl:value-of select="this:checkID('Tax_Declaration_Component_ID','Tax Declaration Text',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'TAX_DECLARATION_NUMERIC_COMPONENT')">
                <xsl:value-of select="this:checkID('Tax_Declaration_Component_ID','Tax Declaration Numeric',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'TAX_DECLARATION_COMPONENT_CATEGORY')">
                <xsl:value-of select="this:checkID('Tax_Declaration_Component_Category_ID','Tax Declaration Component Categrory',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'TAX_APPLICABILITY')">
                <xsl:value-of select="this:checkID('Tax_Applicability_ID','Tax Applicability',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'TAX_RECOVERABILITY-')">
                <xsl:value-of select="this:checkID('Tax_Recoverability_Object_ID','Tax Recoverability',$id)"/>
            </xsl:when>
        </xsl:choose>
    </xsl:template>
    
    <xsl:template match="wd:Business_Process_Security_Policy_Data/wd:Business_Process_Type_Reference">
    <item>
    <id><xsl:value-of select="wd:ID[@wd:type='Business_Process_Type']"/></id>
    <name><xsl:value-of select="@wd:Descriptor"/></name>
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
        <!--<xsl:apply-templates select="copy-of()" mode="in-memory"/>-->
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <id><xsl:value-of select="$cp/wd:ID"/></id>
            
            <name><xsl:value-of select="$cp/wd:Description"/></name>
            <xsl:if test="starts-with($cp/wd:ID,'CONDITION_RULE')">
                <xsl:value-of select="this:checkID('Condition_Rule_ID','Custom Object Rule',$cp/wd:ID)"/>
            </xsl:if>
        </item>
    </xsl:template>
    
  
    
    
    
    <xsl:template match="wd:Name | wd:Custom_Object_Name | wd:Rule_Description | wd:Description | wd:Filename | wd:Validation_Name | wd:Leave_Family_Name | wd:Leave_Type_Name">
    <name><xsl:value-of select="."/></name>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Object_Alias | wd:Condition_Rule_ID | wd:x509_Public_Key_ID | wd:Validation_ID | wd:Leave_Family_ID | wd:Leave_Type_ID">
    <xsl:variable name="id" select="copy-of()"/>
        <id><xsl:value-of select="$id"/></id>
        <xsl:choose>
            <xsl:when test="starts-with($id,'CONDITION_RULE')">
                <xsl:value-of select="this:checkID('Condition_Rule_ID','Condition Rule',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'CUSTOM_OBJECT_USER_DEFINED_VALIDATION')">
                <xsl:value-of select="this:checkID('Custom_Object_User_Defined_Validation_ID','Validation Rule',$id)"/>
            </xsl:when>
            <xsl:when test="starts-with($id,'X509_PUBLIC_KEY-')">
                <xsl:value-of select="this:checkID('Certificate_ID','X509 Public Key',$id)"/>
            </xsl:when>
        </xsl:choose>
       
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Security_Segment_Data">
        
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <name><xsl:value-of select="$cp/wd:Name"/></name>
            <id><xsl:value-of select="$cp/wd:ID"/></id>
        </item>
        
        <xsl:if test="starts-with($cp/wd:ID,'INTEGRATION_SYSTEM_SECURITY_SEGMENT-')">
            <xsl:value-of select="this:checkID('Integration_System_Security_Segment_ID','Integration Segment',$cp/wd:ID)"/>
        </xsl:if>
        
    </xsl:template>
    
  
    
    <xsl:template match="wd:Integration_System_Security_Group__Unconstrained__Data">
        <xsl:variable name="id" select="@wd:ID/copy-of()"/>
        <xsl:variable name="nm" select="wd:Name/copy-of()"/>
        <item>
            <name><xsl:value-of select="$nm"/></name>
            <id><xsl:value-of select="$id"/></id>
            <xsl:if test="starts-with($id,'INTEGRATION_SYSTEM_SECURITY_GROUP__UNCONSTRAINED_')">
                <xsl:value-of select="this:checkID('Tenant_Security_Group_ID','ISSG',$id)"/>
            </xsl:if>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Segment-Based_Security_Group_Data">
        <xsl:variable name="id" select="@wd:Tenant_Security_Group_ID/copy-of()"/>
        <xsl:variable name="nm" select="wd:Name/copy-of()"/>
        <item>
            <name><xsl:value-of select="$nm"/></name>
            <id><xsl:value-of select="$id"/></id>
        </item>
        <xsl:if test="starts-with($id,'SEGMENT-BASED_SECURITY_GROUP')">
            <xsl:value-of select="this:checkID('Tenant_Security_Group_ID','ISSG',$id)"/>
        </xsl:if>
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
        <xsl:if test="starts-with($cp/wd:PGP_Public_Key_ID,'PGP_PUBLIC_KEY')">
            <xsl:value-of select="this:checkID('Certificate_ID','ISSG',$cp/wd:PGP_Public_Key_ID)"/>
        </xsl:if>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Integration_Service_Data | wd:Tenanted_Report_Definition_Data | wd:Tenanted_Report_Definition_Base_Data">
        <xsl:variable name="cp" select="copy-of()"/>
        <item>
            <name><xsl:value-of select="$cp/wd:Name"/></name>
            <id><xsl:value-of select="$cp/wd:Name"/></id>
        </item>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Name | wd:User_Name | wd:Sequence_Name | wd:Business_Process_Definition_Name | wd:FileName 
        | wd:Cloud_Collection_Name | wd:Template_Model_Name | wd:Time_Off_Type_Name
        | wd:Domain_Security_Policy_Name | wd:Integration_Enumeration_Definition_Name | wd:XSLT_Attachment_Transformation_Name | wd:Document_Tag_Name 
        | wd:Custom_Integration_Service_Name | wd:Tenanted_Report_Definition_Name | wd:Report_Tag_Name | wd:Custom_Business_Form_Layout_Name 
        | wd:Custom_Business_Form_Report_Design_Translation_Attachment_Name | wd:Custom_Business_Form_Report_Design_Attachment_Name | wd:Analytic_Indicator_Name | wd:Domain_Name">
        <name><xsl:value-of select="."/></name>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_ID | wd:Integration_System_Reference/wd:ID | wd:Sequence_ID | wd:Business_Process_Definition_ID | wd:File_ID 
        | wd:Cloud_Collection_ID | wd:Template_Model_ID | wd:Subdomain_Reference/wd:ID | wd:Document_ID | wd:Time_Off_Type_Reference/wd:ID 
        | wd:Domain_Security_Policy_ID | wd:Integration_Enumeration_Definition_ID | wd:XSLT_Attachment_Transformation_ID | wd:Document_Tag_ID 
        | wd:Custom_Integration_Service_ID | wd:Tenanted_Report_Definition_ID | wd:Report_Tag_ID | wd:Custom_Business_Form_Layout_ID | wd:Time_Off_Type_ID 
        | wd:Custom_Business_Form_Report_Design_Translation_Attachment_ID | wd:Custom_Business_Form_Report_Design_Attachment_ID | wd:Analytic_Indicator_ID | wd:Domain_Reference/wd:ID | wd:Dataset_ID">
       
        <xsl:variable name="id" select="copy-of()"/>
        <id><xsl:value-of select="$id"/></id>
        <xsl:choose>
            <xsl:when test="starts-with($id,'SEQUENCE_GENERATOR-')">
                <xsl:value-of select="this:checkID('Sequence_Generator_ID','sequence generator',$id)"/>
            </xsl:when>
        </xsl:choose>
    </xsl:template>
    
    
    
    <xsl:function name="this:checkID">
        <xsl:param name="target_type"/>
        <xsl:param name="object"/>
        <xsl:param name="id"/>
       
        <xsl:message select="concat($target_type,'^',$id,'|', $id, ' appears to be a default value for the reference ID of a ', $object, '. To avoid potentially overwriting data in the target tenant, consider changing its value before running this integration again.')"/>
       
    </xsl:function>
    
</xsl:stylesheet>