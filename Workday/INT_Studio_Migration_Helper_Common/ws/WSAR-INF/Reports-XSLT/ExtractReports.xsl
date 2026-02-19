<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="p.web.service.version" select="'v33.0'"/>
  
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy"/>
    <xsl:mode streamable="no" on-no-match="shallow-copy" name="in-memory"/>
 
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}">
        <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
  
    <xsl:template match="wd:Tenanted_Report_Definition_Data | wd:Report_Tag_Data | wd:Custom_Business_Form_Layout_Data | wd:Custom_Business_Form_Report_Design_Translation_Attachment_Data | wd:Custom_Business_Form_Report_Design_Attachment_Data | wd:Analytic_Indicator_Data">
            <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Tenanted_Report_Definition_Base_Data">
       <!-- <xsl:copy-of select="copy-of()[count(child::*)>4]"/>-->
        <xsl:apply-templates select="copy-of()[count(child::*)>4]" mode="in-memory"/>
    </xsl:template>
    
  <!--  <xsl:template match="wd:Business_Object_Reference | wd:Tenanted_Report_Definition_System_User_Reference | wd:Prompt_External_Parameter_Reference | wd:Column_Group_Business_Object_Reference | wd:Web_Service_API_Version_Reference | wd:Worklet_Landing_Page_Reference" mode="copy">
        <!-\-<xsl:apply-templates select="copy-of()" mode="in-memory"/>-\->
        <xsl:variable name="cp" select="copy-of()"/>
        <xsl:element name="{name()}">
            <xsl:choose>
                <xsl:when test="$cp/wd:ID[@wd:type!='WID']">
                    <xsl:copy-of select="$cp/wd:ID[@wd:type!='WID']"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:copy-of select="$cp/wd:ID[@wd:type='WID']"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:element>
    </xsl:template>-->
    
    <xsl:template match="wd:Web_Service_API_Version_Reference" priority="1" mode="in-memory">
        <xsl:variable name="rpt.api" as="xs:decimal" select="xs:decimal(replace(wd:ID[@wd:type='Version'],'v',''))"/>
        <xsl:variable name="max.api" as="xs:decimal" select="xs:decimal(replace($p.web.service.version,'v',''))"/>
        <xsl:choose>
            <xsl:when test="$rpt.api > $max.api">
                <wd:Web_Service_API_Version_Reference>
                    <wd:ID wd:type="Version"><xsl:value-of select="$p.web.service.version"/></wd:ID>
                </wd:Web_Service_API_Version_Reference>
            </xsl:when>
            <xsl:otherwise>
                <xsl:copy-of select="."/>
            </xsl:otherwise>
        </xsl:choose>
       
    </xsl:template>
    
    <xsl:template match="wd:Custom_Business_Form_Layout_Token_Data" mode="in-memory">
        <wd:Custom_Business_Form_Layout_Token_Data>
            <xsl:copy-of select="wd:Token_Name"/>
            <xsl:copy-of select="wd:Token_Value"/>
        </wd:Custom_Business_Form_Layout_Token_Data>
    </xsl:template>
    
   
    <xsl:template match="node()[wd:ID/@wd:type]" mode="in-memory">
        <xsl:element name="{name()}">

            <!--   If there is more than one child wd:ID, copy them all except the WID
            If there is only one child of WID, copy it-->
            
            
            <xsl:choose>
                <xsl:when test="count(child::*[name()='wd:ID']) > 1">
                    <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
                </xsl:when>
                <xsl:when test="count(child::*[name()='wd:ID']) = 1">
                    <xsl:copy-of select="wd:ID"/>
                </xsl:when>
                
            </xsl:choose>
            
            <xsl:copy-of select="child::*[name()!='wd:ID']"/>
            
         
            
        </xsl:element>
    </xsl:template>
  
</xsl:stylesheet>