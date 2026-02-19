<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="xs env map"
    version="3.0">
     
    <xsl:output indent="yes"/>

    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip" name="in-memory"/>

    
    
    <xsl:template match="BPSec">
  <wd:root>
       
            <xsl:iterate select="*">
                <xsl:param name="inbound" as="item()?"/>
 
                <xsl:choose>
        
                    <xsl:when test="self::wd:root">
                        <xsl:copy-of select="@wd:version"/>
                        
                        <xsl:next-iteration>
                            <xsl:with-param name="inbound" select="snapshot()"/>
                        </xsl:next-iteration>
                        
                    </xsl:when>
                    
                    <xsl:otherwise>
                        
                        <xsl:apply-templates select=".">
                            <xsl:with-param name="inbound" select="$inbound" tunnel="yes"/>
                        </xsl:apply-templates>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:iterate>
  </wd:root>
        
    </xsl:template>
    
   
    
    
    <xsl:template match="wd:Business_Process_Security_Policy_Data">
        <xsl:param name="inbound" tunnel="yes"/>

        <xsl:apply-templates select="copy-of()[wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type']=$inbound/wd:Business_Process_Security_Policy_Data/wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type']]" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Business_Process_Security_Policy_Data" mode="in-memory">
        <xsl:param name="inbound" tunnel="yes"/>

        <xsl:variable name="dom.name" select="wd:Business_Process_Type_Reference/wd:ID[@wd:type='Business_Process_Type']"/>
    <!-- <xsl:variable name="disabled" select="wd:Disabled='1'"/>-->
             
        <xsl:choose>
            <xsl:when test="wd:View_Event_Security_Policy_Permission_Data[not(wd:Security_Group_Reference)]">
                <xsl:message select="concat('ERROR:There are pending security policy changes for ', $dom.name, '. These must be committed by running Activate Pending Security Policy Changes before any further changes can be made.')"/>        
            </xsl:when>
          
            <xsl:otherwise>
        
 
              <xsl:variable name="current.node" select="copy-of()"/>
       
                  <!--Find if there is a match on the operation
                  If there is check if there is match on the sec group-->
                  
                <xsl:variable name="inbound.policy" select="$inbound/wd:Business_Process_Security_Policy_Data[wd:Business_Process_Type_Reference/wd:ID=$dom.name]"/>
              
          <!--    <XXX><xsl:copy-of select="$inbound.policy"/></XXX>-->
                   
                  <xsl:variable name="missing">                            
                      <xsl:for-each select="$inbound.policy/child::*[wd:Security_Group_Reference]">
                          <xsl:variable name="child.name" select="name()"/>
                          <Permission>
                              <Name><xsl:value-of select="$child.name"/></Name>
                              <ID><xsl:value-of select="wd:Action_Reference/wd:ID"/></ID>
                                     
                              <xsl:variable name="cur.policy" select="$current.node/child::*[name()=$child.name]"/>
                              <xsl:for-each select="wd:Security_Group_Reference">
                                  <xsl:variable name="sec.group" select="wd:ID[@wd:type!='WID']"/>
                                  <xsl:if test="not($cur.policy[wd:Security_Group_Reference/wd:ID[@wd:type!='WID']=$sec.group])">
                                      <xsl:copy-of select="."/>
                                  </xsl:if>
                              </xsl:for-each>
                          </Permission>
                      </xsl:for-each>
                  </xsl:variable>
                
                
         
      
                 <xsl:choose>
                     <xsl:when test="$missing/Permission/wd:Security_Group_Reference">
                          
                         <wd:Business_Process_Security_Policy_Data>
                             <xsl:for-each select="child::*">
                                 <xsl:variable name="elm.name" select="name()"/>
                                 <xsl:variable name="elm.id" select="wd:Action_Reference/wd:ID"/>
                                 <xsl:element name="{$elm.name}">
                                    <!-- <ExistingOnes>-->
                                         <xsl:copy-of select="child::*"/>
                                     <!--</ExistingOnes>-->
                                     
                                  <!--  <NewDomain>-->
                                        <xsl:variable name="missing.element" select="if ($elm.name='wd:Event_Action_Security_Policy_Data') then $missing/Permission[Name=$elm.name and ID=$elm.id] else $missing/Permission[Name=$elm.name]"/>
                                        <xsl:copy-of select="$missing.element/wd:Security_Group_Reference"/> 
                                   
                                     <xsl:variable name="missing.groups">
                                         <xsl:value-of select="$missing.element/wd:Security_Group_Reference/wd:ID" separator=", "/>
                                     </xsl:variable>
                              
                                     <xsl:variable name="miss.group.name" select="concat(substring-after(substring-before($missing.element/Name,'_Event_Security_Policy'),'wd:'),' ',$missing.element/ID)"/>
                                     <xsl:if test="$missing.element/wd:Security_Group_Reference">
                                         <xsl:message select="concat($dom.name, ' - ', $miss.group.name,' - ', $missing.groups, ' added')"/>
                                     </xsl:if>
                                    <!--</NewDomain>-->
                                 
                                 </xsl:element>
                             </xsl:for-each>
                         </wd:Business_Process_Security_Policy_Data>
                     </xsl:when>
                     <xsl:otherwise>
                         <xsl:message select="concat('No changes will be made to ', $dom.name)"/>      
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:otherwise>
        </xsl:choose>
            
        
    </xsl:template>
      

</xsl:stylesheet>