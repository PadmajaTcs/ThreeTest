<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0" default-mode="streaming">
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="streaming"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    
    <xsl:template match="wd:Business_Process_Step_Data" mode="streaming">
      <!--  Don't output any steps with a delivery pointing to another step in the BP
        The frst time we call this, the other steps won't exist yet, so we need to write all the other steps in the first pass, 
        then do the full write-->
        
            <!--<xsl:copy-of select="copy-of()[not(wd:Document_Delivery_Configuration_Data/wd:Deliver_From_Integration_Step_Reference)]/child::*[name()!='wd:Run_As_User_Reference']"/>-->
            <xsl:apply-templates select="copy-of()[not(wd:Document_Delivery_Configuration_Data/wd:Deliver_From_Integration_Step_Reference)]" mode="in-memory"/>
        
        
    </xsl:template>
    
    
    <xsl:template match="wd:Business_Process_Step_Data" mode="in-memory">
        <wd:Business_Process_Step_Data>
        <xsl:apply-templates mode="streaming"/>
        </wd:Business_Process_Step_Data>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_ID | wd:ID[@wd:type='Integration_System_ID']" mode="streaming">
        <xsl:element name="{name()}">
            <xsl:copy-of select="@*"/>
            <!--Replace spaces with underscores-->
            <xsl:variable name="no.space" select="replace(.,' ','_')"/>
            <!--Remove any non alpha numeric characters (excluding underscores and / hyphens)-->
            <xsl:value-of select="replace($no.space,'[^a-zA-Z0-9_/-]','')"/>
        </xsl:element>
    </xsl:template>
    
    
</xsl:stylesheet>