<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    exclude-result-prefixes="#all"
    version="3.0">
  
  <xsl:param name="p.web.service.version"/>
  <!--  <xsl:param name="security.prefix" select="current-dateTime()"/>-->
  
    <xsl:accumulator name="sec.groups" as="map(xs:string,xs:string)" initial-value="map{}"
        streamable="yes">
        <xsl:accumulator-rule match="wd:Integration_System_Security_Group__Unconstrained__Data"
            select="map:put($value, string(@wd:ID), '')"/>
    </xsl:accumulator>
  
  <xsl:output indent="yes"/>
  
    <xsl:mode streamable="yes" on-no-match="shallow-skip" exclude-result-prefixes="#all" use-accumulators="#all"/>
  <!--  <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy" exclude-result-prefixes="#all"/>-->
    <xsl:mode streamable="no" on-no-match="shallow-skip" name="in-memory" exclude-result-prefixes="#all" use-accumulators="#all"/>
    
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
           <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
   
    
    <xsl:template match="wd:Domain_Security_Policy_Data">
            <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    
    <xsl:template match="wd:Domain_Security_Policy_Data" mode="in-memory">
      <xsl:choose>
          <xsl:when test="wd:Security_Policy_Permission_Data[wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]]
              or wd:Security_Subpolicy_Data[wd:Security_Subpolicy_Permission_Data[wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]]]">
               <wd:Domain_Security_Policy_Data>
                   <xsl:copy-of select="child::*[not(name()=('wd:Security_Policy_Permission_Data','wd:Security_Subpolicy_Data'))]"/>
                   <xsl:apply-templates mode="in-memory"/>
               </wd:Domain_Security_Policy_Data>
          </xsl:when>
        
          <xsl:otherwise>
              <xsl:apply-templates mode="in-memory"/>
          </xsl:otherwise>
      </xsl:choose>
    
        
       
    </xsl:template>
    
  
    
    <xsl:template match="wd:Security_Policy_Permission_Data[wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]]" mode="in-memory">
        <!--Only output this if at least one wd:Security_Group_Reference is in map-->
           <wd:Security_Policy_Permission_Data>
                <xsl:for-each select="wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]">
                    <wd:Security_Group_Reference>
                        <wd:ID wd:type="Tenant_Security_Group_ID">
                            <xsl:value-of select="wd:ID[@wd:type='Tenant_Security_Group_ID']"/>
                        </wd:ID>
                    </wd:Security_Group_Reference>
                </xsl:for-each>
                    <wd:Security_Operation_Reference>
                    <xsl:copy-of select="wd:Security_Operation_Reference/wd:ID[@wd:type!='WID']"/>
                </wd:Security_Operation_Reference>
            </wd:Security_Policy_Permission_Data>

    </xsl:template>
    
    <xsl:template match="wd:Security_Subpolicy_Data[wd:Security_Subpolicy_Permission_Data[wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]]]" mode="in-memory">
    
        
        <wd:Security_Subpolicy_Data>
            <xsl:copy-of select="child::*[name()!='wd:Security_Subpolicy_Permission_Data']"/>
            
            <xsl:for-each select="wd:Security_Subpolicy_Permission_Data[wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]]">
                <wd:Security_Subpolicy_Permission_Data>
                       <xsl:for-each select="wd:Security_Group_Reference[wd:ID[@wd:type='Tenant_Security_Group_ID'] and map:contains(accumulator-after('sec.groups'),wd:ID[@wd:type='Tenant_Security_Group_ID'])]">
                          
                           <wd:Security_Group_Reference>
                               <wd:ID wd:type="Tenant_Security_Group_ID">
                                   <xsl:value-of select="wd:ID[@wd:type='Tenant_Security_Group_ID']"/>
                               </wd:ID>
                           </wd:Security_Group_Reference>
                           
                           
                       </xsl:for-each>
                       <wd:Security_Operation_Reference>
                           <xsl:copy-of select="wd:Security_Operation_Reference/wd:ID[@wd:type!='WID']"/>
                       </wd:Security_Operation_Reference>
                </wd:Security_Subpolicy_Permission_Data>
            </xsl:for-each>
            
        
        </wd:Security_Subpolicy_Data>
        
      
    </xsl:template>
   
</xsl:stylesheet>