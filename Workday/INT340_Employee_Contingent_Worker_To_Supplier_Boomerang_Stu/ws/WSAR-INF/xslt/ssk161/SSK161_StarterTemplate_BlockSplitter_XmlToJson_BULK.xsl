<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema" 
	xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
	xmlns:ctx="java:com.capeclear.mediation.MediationContext"
	xmlns:ssk="urn:com.workday.custom.ssk.common" 
	xmlns:ns="urn:your.namespace" 
	exclude-result-prefixes="xsd tube ctx ssk ns" 
    version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip" name="burst"/>
    
    <xsl:output method="text" indent="no" encoding="UTF-8"/>

    <xsl:param name="sskXsltLibExtendJson" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibExtendJson')" static="yes"/>
    <!--
    <xsl:param name="sskXsltLibExtendJson" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibExtendJson')" static="yes"/>

        FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
   
      Comment out the parameter definitions above for sskXsltLibExtendJson and then uncomment the one below.
      Update the file path to be accurate for your system and workspace.  The one given illustrates a Windows-based PC. 

    <xsl:param name="sskXsltLibExtendJson" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/KSS-Extend/INT0324_KSS_Extend/ws/WSAR-INF/xslt/ssk161/SSK161_FunctionLib_ExtendJson.xsl'" static="yes"/> 
    <xsl:param name="sskXsltLibExtendJson" as="xsd:string" select="'file:/T:/KSS-Extend/INT0324_KSS_Extend/ws/WSAR-INF/xslt/ssk161/SSK161_FunctionLib_ExtendJson'" static="yes"/> 
   -->
    <xsl:include _href="{$sskXsltLibExtendJson}"/>    
    
    <!-- 
        The /Blocks/Block template is designed to work as-is with the SSK116 BlockSplitter and multiple threads.
        No changes should be required.  The context data should be a batch of up to 100 records based on SSK116 parameter configuration.
        The template will produce a properly formatted JSON document ready for use as the request body to an Extend bulk REST endpoint.
    -->
    <xsl:template match="/Blocks/Block">
        <xsl:value-of select="'{&quot;data&quot;:['"/>
        <xsl:iterate select="*">
            <xsl:param name="counter" as="xsd:integer" select="0"/>

            <xsl:if test="$counter gt 0">
                <xsl:value-of select="','"/>                
            </xsl:if>
            <xsl:apply-templates select="./copy-of()" mode="burst"/>
            
            <xsl:next-iteration>
                <xsl:with-param name="counter" select="$counter + 1"/>
            </xsl:next-iteration>
        </xsl:iterate>
        <xsl:value-of select="']}'"/>
    </xsl:template>
    
    <xsl:template match="ns:yourNodeName" mode="burst">
        <xsl:value-of select="'{'"/>        
        <xsl:value-of select="ssk:jsonFieldAsString('yourFieldName', ns:xpathToYourValue)"/>
        <xsl:value-of select="'}'"/>
    </xsl:template>
</xsl:stylesheet>
