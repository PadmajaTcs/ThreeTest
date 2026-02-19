<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="#all"
    version="3.0">
  
  <xsl:param name="p.web.service.version"/>
  <!--  <xsl:param name="security.prefix" select="current-dateTime()"/>-->
  
<!--    <xsl:accumulator name="sec.groups" as="map(xs:string,xs:string)" initial-value="map{}"
        streamable="yes">
        <xsl:accumulator-rule match="wd:Request_Criteria/wd:Security_Group_Reference/wd:ID[@wd:type='Tenant_Security_Group_ID']/text()"
            select="map:put($value, string(.), '')"/>
    </xsl:accumulator>
-->  
  <xsl:output indent="yes"/>
  
    <xsl:mode streamable="yes" on-no-match="shallow-skip" exclude-result-prefixes="#all" use-accumulators="#all"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy" exclude-result-prefixes="#all"/>
    <xsl:mode streamable="no" on-no-match="shallow-copy" name="in-memory" exclude-result-prefixes="#all" use-accumulators="#all"/>
    
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
        <xsl:apply-templates/>
   
            
            
        </wd:root>
    </xsl:template>
    
   
  
    <xsl:template match="wd:Integration_System_User_Data | wd:Integration_System_Security_Group__Unconstrained__Data">
        <!-- <xsl:element name="{name()}">-->
            <!--<xsl:apply-templates mode="copy"/>-->
             <xsl:apply-templates select="copy-of()" mode="in-memory"/>
        <!--</xsl:element>-->
        
    </xsl:template>
    
    <xsl:template match="wd:Segment-Based_Security_Group_Data | wd:Domain_Security_Policy_Data">
        <xsl:element name="{name()}">
    <xsl:copy-of select="@*"/>        
            <xsl:apply-templates mode="copy"/>
        </xsl:element>
    </xsl:template>
    
    
    
  <!--  <xsl:template match="wd:Security_Policy_Permission_Data" mode="in-memory">
        <!-\-Only output this if at least one wd:Security_Group_Reference is in map-\->

        <xsl:if test="wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]">

            <wd:Security_Policy_Permission_Data>
                <xsl:for-each select="wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]">
                    <wd:Security_Group_Reference>
                        <wd:ID wd:type="Tenant_Security_Group_ID">
                            <!-\-<xsl:value-of select="concat(wd:ID[@wd:type='Tenant_Security_Group_ID'],$security.prefix)"/>-\->
                            <xsl:value-of select="wd:ID[@wd:type='Tenant_Security_Group_ID']"/>
                        </wd:ID>
                    </wd:Security_Group_Reference>
                </xsl:for-each>
                <xsl:copy-of select="child::*[name()!='wd:Security_Group_Reference']"/>
            </wd:Security_Policy_Permission_Data>
        </xsl:if>
    </xsl:template>
  -->  
    <!--<xsl:template match="wd:Security_Policy_Permission_Data" mode="in-memory">
        <xsl:if test="wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID']]">
            <xsl:if test="wd:Security_Group_Reference[map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]">
                <xsl:copy-of select="."/>
            </xsl:if>
        </xsl:if>-->
        
    <!--</xsl:template>-->
    
  <!--  <xsl:template match="wd:Name | wd:ID[@wd:type='Tenant_Security_Group_ID']" mode="copy">
        <!-\-<xsl:element name="{name()}">
            <xsl:copy-of select="@*"/>
            <xsl:value-of select="concat(.,$security.prefix)"/>
        </xsl:element>-\->
        <xsl:copy-of select="."/>
    </xsl:template>
  -->  
    <xsl:template match="wd:Security_Segment_Reference" mode="copy">
        <xsl:element name="{name()}">
            <xsl:for-each select="wd:ID[@wd:type!='WID']">
                <wd:ID>
                    <xsl:attribute name="wd:type" select="@wd:type"/>
                    <!--<xsl:value-of select="concat(.,$security.prefix)"/>-->
                    <xsl:value-of select="."/>
                </wd:ID>
            </xsl:for-each>
 
        </xsl:element>
    </xsl:template>
    
    <xsl:template match="wd:Security_Group_Reference|wd:Security_Operation_Reference" mode="copy">
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
        
    </xsl:template>
    
    <xsl:template match="wd:Security_Group_Reference|wd:Security_Operation_Reference" mode="in-memory">
        <xsl:element name="{name()}">
            <xsl:choose>
                <xsl:when test="count(wd:ID)=1"><xsl:copy-of select="wd:ID"/></xsl:when>
                <xsl:otherwise><xsl:copy-of select="wd:ID[@wd:type!='WID']"/></xsl:otherwise>
            </xsl:choose>
            
        </xsl:element>
    </xsl:template>
    
  <!-- <xsl:template match="wd:ID[@wd:type='WID']" mode="copy">
       <!-\-Do nothing-\->
   </xsl:template>
  -->
</xsl:stylesheet>