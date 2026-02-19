<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="xs env map"
    version="3.0">
     
    <xsl:output indent="yes"/>

    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" exclude-result-prefixes="#all" use-accumulators="#all"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy" exclude-result-prefixes="#all"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip" name="in-memory" exclude-result-prefixes="#all" use-accumulators="#all"/>

    
    
    <xsl:template match="Domains">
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
    
    <xsl:template match="wd:Response_Data/wd:Domain_Security_Policy/wd:Domain_Security_Policy_Data">
        <xsl:param name="inbound" tunnel="yes"/>
        
        <xsl:apply-templates select="copy-of()[wd:Domain_Name=$inbound/wd:Domain_Security_Policy_Data/wd:Domain_Name]" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Domain_Security_Policy_Data" mode="in-memory">
       
        <xsl:param name="inbound" tunnel="yes"/>
        
        <xsl:variable name="dom.name" select="wd:Domain_Name"/>
        <xsl:variable name="disabled" select="wd:Disabled='1'"/>
        <xsl:variable name="inbound.policy" select="$inbound/wd:Domain_Security_Policy_Data[wd:Domain_Name=$dom.name]"/>
             
        <xsl:choose>
            <xsl:when test="wd:Security_Policy_Permission_Data[not(wd:Security_Group_Reference)] or wd:Security_Subpolicy_Data/wd:Security_Subpolicy_Permission_Data[not(wd:Security_Group_Reference)]">
                <xsl:message select="concat('ERROR:There are pending security policy changes for ', $dom.name, '. These must be committed by running Activate Pending Security Policy Changes before any further changes can be made.')"/>        
            </xsl:when>
            <xsl:when test="wd:Disabled != $inbound.policy/wd:Disabled">
                <xsl:variable name="msg.one" select="if (wd:Disabled='1') then ' is disabled on this tenant but is emabled on the source tenant.' else ' is enabled on this tenant but disabled on the source tenant.'"/>
                
                <xsl:message select="concat('WARN ',$dom.name, $msg.one, ' No updates will be made.')"></xsl:message>
            </xsl:when>
          
            <xsl:otherwise>
        
 
              <xsl:variable name="current.node" select="copy-of()"/>
       
                  <!--Find if there is a match on the operation
                  If there is check if there is match on the sec group-->
                  
                 
              
           
                  <xsl:variable name="missing">       
                     
                     <xsl:for-each select="$inbound.policy/wd:Security_Policy_Permission_Data">
                         <xsl:variable name="sec.op" select="wd:Security_Operation_Reference/wd:ID[@wd:type='Security_Operation_ID']"/>
   
                         <!--Is there the same op in the current node-->
                              <xsl:for-each select="wd:Security_Group_Reference">
                             
                                  <xsl:variable name="group.type" select="if (wd:ID[@wd:type!='WID']) then wd:ID[@wd:type!='WID']/@wd:type else 'WID'"/>
                                  <xsl:variable name="user.id" select="wd:ID[@wd:type=$group.type]"/>
                             <!--Does it exist in current ?-->
                             
                                  <xsl:if test="not($current.node/wd:Security_Policy_Permission_Data[wd:Security_Operation_Reference/wd:ID[@wd:type='Security_Operation_ID']=$sec.op]/wd:Security_Group_Reference[wd:ID[@wd:type=$group.type]=$user.id])">
                                     <Domain>
                                         <wd:Security_Policy_Permission_Data>
                                             <wd:Security_Group_Reference>
                                                <wd:ID>
                                                     <xsl:attribute name="wd:type" select="$group.type"/>
                                                    <xsl:value-of select="$user.id"/>
                                                </wd:ID>
                                            </wd:Security_Group_Reference>
                                            <wd:Security_Operation_Reference>
                                                 <wd:ID wd:type="Security_Operation_ID"><xsl:value-of select="$sec.op"/></wd:ID>
                                            </wd:Security_Operation_Reference>
                                        </wd:Security_Policy_Permission_Data>
                                    </Domain>
                              </xsl:if>
                         </xsl:for-each>
                     </xsl:for-each>
                      
                      
                             
                      <xsl:for-each select="$inbound.policy/wd:Security_Subpolicy_Data">
                          
                          <xsl:variable name="sub.domain.name" select="wd:Domain_Name"/>
                          <xsl:variable name="sub.domain.disabled" select="wd:Disabled='1'"/>
                          <SubDomain>
                            <Domain_Name><xsl:value-of select="$sub.domain.name"/></Domain_Name>
                          
                            <xsl:for-each select=" wd:Security_Subpolicy_Permission_Data">
                                 <xsl:variable name="sec.op" select="wd:Security_Operation_Reference/wd:ID[@wd:type='Security_Operation_ID']"/>
                                 <xsl:for-each select="wd:Security_Group_Reference">
                                     <xsl:variable name="group.type" select="if (wd:ID[@wd:type!='WID']) then wd:ID[@wd:type!='WID']/@wd:type else 'WID'"/>
                                     <xsl:variable name="user.id" select="wd:ID[@wd:type=$group.type]"/>                                    
                                     
                                     <xsl:variable name="current.subpolicy.data" select="$current.node/wd:Security_Subpolicy_Data[wd:Domain_Name=$sub.domain.name]"/>
                                   
                                     <!--Is there the same op in the current node-->
                                     <xsl:if test="not($current.node/wd:Security_Subpolicy_Data[wd:Domain_Name=$sub.domain.name]/wd:Security_Subpolicy_Permission_Data[wd:Security_Operation_Reference/wd:ID[@wd:type='Security_Operation_ID']=$sec.op]/wd:Security_Group_Reference[wd:ID[@wd:type!='WID']=$user.id])">
                                      
                                      <xsl:choose>
                                          <xsl:when test="$current.subpolicy.data/wd:Disabled != $sub.domain.disabled">
                                              <DISABLED></DISABLED>
                                          </xsl:when>
                                      <xsl:otherwise>
                                         
                                         <wd:Security_Subpolicy_Permission_Data>
                                             <wd:Security_Group_Reference>
                                                 <wd:ID>
                                                     <xsl:attribute name="wd:type" select="$group.type"/>
                                                     <xsl:value-of select="$user.id"/>
                                                 </wd:ID>
                                             </wd:Security_Group_Reference>
                                             
                                             <wd:Security_Operation_Reference>
                                                 <wd:ID wd:type="Security_Operation_ID"><xsl:value-of select="$sec.op"/></wd:ID>
                                             </wd:Security_Operation_Reference>
                                         </wd:Security_Subpolicy_Permission_Data>
                                      </xsl:otherwise>
                                      </xsl:choose>
                                         
                                     </xsl:if>
                                 </xsl:for-each>
                            </xsl:for-each>
                          </SubDomain>
                      </xsl:for-each>
                              
                  
                  </xsl:variable>
      
      
   
      
                 <xsl:choose>
                     <xsl:when test="$missing/Domain or $missing/SubDomain/wd:Security_Subpolicy_Permission_Data">
                         <!--<ZZZ><xsl:copy-of select="$missing"></xsl:copy-of></ZZZ>-->
                         
                         <xsl:choose>
                             <xsl:when test="$disabled and $inbound.policy/wd:Disabled='0'">
                                 <xsl:message select="concat('ERROR:',$dom.name,' is disabled. To apply updates to this domain, enable the domain and rerun this integration.')"/>    
                             </xsl:when>
                             <xsl:when test="$missing/SubDomain/DISABLED">
                                 <xsl:for-each select="$missing/SubDomain[DISABLED]">
                                     <xsl:message select="concat('ERROR:',Domain_Name,' is disabled. To apply updates to this subdomain, enable the subdomain and rerun this integration.')"/>
                                 </xsl:for-each>
                                 
                             </xsl:when>
                        <xsl:otherwise>
                        
                         
                         <wd:Domain_Security_Policy_Data>
                             <xsl:copy-of select="child::*[not(name()=('wd:Security_Policy_Permission_Data','wd:Security_Subpolicy_Data'))]"/>
                       <!-- <NewDomain>-->
                             <xsl:copy-of select="$missing/Domain/wd:Security_Policy_Permission_Data"/> 
                             <xsl:for-each select="$missing/Domain/wd:Security_Policy_Permission_Data">
                                 <xsl:variable name="sec.op" select="wd:Security_Operation_Reference/wd:ID"/>
                                 <xsl:for-each select="wd:Security_Group_Reference">
                                    <xsl:message select="concat($dom.name, ' - ', wd:ID, ' added with ',$sec.op)"/>
                                 </xsl:for-each>
                             </xsl:for-each>
                           
                         
                        <!--</NewDomain>-->
                       
                           <!--  <ExisitngDomains>-->
                             <xsl:for-each select="wd:Security_Policy_Permission_Data">
                                 <wd:Security_Policy_Permission_Data>
                                     <xsl:for-each select="child::*">
                                         <xsl:element name="{name()}">
                                             <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
                                         </xsl:element>
                                         
                                     </xsl:for-each>
                                 </wd:Security_Policy_Permission_Data>
                             </xsl:for-each>
                             <!--</ExisitngDomains>-->
                                   
                             <!--<NewSubs>-->
                             <xsl:for-each select="$missing/SubDomain[wd:Security_Subpolicy_Permission_Data]">
                                 <xsl:variable name="sub.domain.name" select="Domain_Name"/>
                                
                                 <xsl:if test="wd:Security_Subpolicy_Permission_Data">
                                     <wd:Security_Subpolicy_Data>
                                         <!-- Find wd:Security_Subpolicy_Data-->
                                         <xsl:variable name="subpolcy" select="$current.node/wd:Security_Subpolicy_Data[wd:Domain_Name=$sub.domain.name]"/>
                                        <xsl:choose>
                                            <xsl:when test="$subpolcy">
                                                <xsl:copy-of select="$subpolcy/child::*[name()!='wd:Security_Subpolicy_Permission_Data']"/>
                                            </xsl:when>
                                            <xsl:otherwise>
                                                <xsl:copy-of select="child::*[name()!='wd:Security_Subpolicy_Permission_Data']"/>
                                            </xsl:otherwise>
                                        </xsl:choose>
                                         
                                         <!-- 
                                 If target inherits from parent and source is adding an individual permission
                                 Need to copy the parent permissions down to new subdomains
                                 -->
                                         
                                         <xsl:if test="not($subpolcy/wd:Security_Subpolicy_Permission_Data)">
                                             <!--<AddFromParent>-->
                                                 
                                                 <xsl:for-each select="$current.node/wd:Security_Policy_Permission_Data">
                                                     <wd:Security_Subpolicy_Permission_Data>
                                                         <xsl:variable name="sec.op" select="wd:Security_Operation_Reference/wd:ID[@wd:type!='WID']"/>
                                                         <xsl:for-each select="wd:Security_Group_Reference">
                                                             <wd:Security_Group_Reference>
                                                                 <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
                                                                 <xsl:message select="concat($sub.domain.name, ' - ', wd:ID[@wd:type!='WID'], ' copied down from parent with ',$sec.op)"/> 
                                                             </wd:Security_Group_Reference>
                                                         </xsl:for-each>
                                                         <wd:Security_Operation_Reference>
                                                             <xsl:copy-of select="$sec.op"/>
                                                         </wd:Security_Operation_Reference>
                                                     </wd:Security_Subpolicy_Permission_Data>
                                                 </xsl:for-each>
                                             <!--</AddFromParent>-->
                                             
                                         </xsl:if>
                                         
                                         
                                         <!--Add wd:Security_Subpolicy_Permission_Data from missing-->
                                       <!--  <missing>-->
                                         <xsl:copy-of select="wd:Security_Subpolicy_Permission_Data"/>
                                         <xsl:for-each select="wd:Security_Subpolicy_Permission_Data">
                                             <xsl:variable name="sec.op" select="wd:Security_Operation_Reference/wd:ID"/>
                                             <xsl:for-each select="wd:Security_Group_Reference">
                                                <xsl:message select="concat($sub.domain.name, ' - ', wd:ID, ' added with ',$sec.op)"/> 
                                             </xsl:for-each>
                                         </xsl:for-each>
                                         <!--</missing>-->
                                         <!-- Copy all the others-->
                                         <!--<old>-->
                                         <xsl:copy-of select="$subpolcy/wd:Security_Subpolicy_Permission_Data"/>
                                         <!--</old>-->
                                     </wd:Security_Subpolicy_Data>
                                 </xsl:if>
                             </xsl:for-each>
                                     
                             
                             <!--</NewSubs>-->
                             
                          
                             
                             <!--Dont include if already included in Missing above-->
                            <!-- <ExistingSubs>-->
                            
                             <xsl:for-each select="wd:Security_Subpolicy_Data">
                                 <xsl:variable name="sub.domain.name" select="wd:Domain_Name"/>
                                 
                                 <xsl:if test="not($missing/SubDomain[Domain_Name=$sub.domain.name]/wd:Security_Subpolicy_Permission_Data)">
                                 <wd:Security_Subpolicy_Data>
                                     <xsl:copy-of select="child::*[name()!='wd:Security_Subpolicy_Permission_Data']"/>
                                     <xsl:for-each select="wd:Security_Subpolicy_Permission_Data">
                                         <wd:Security_Subpolicy_Permission_Data>
                                             <xsl:for-each select="child::*">
                                                 <xsl:element name="{name()}">
                                                     <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
                                                 </xsl:element>
                                                 
                                             </xsl:for-each>
                                         </wd:Security_Subpolicy_Permission_Data>
                                     </xsl:for-each>
                                    
                                 </wd:Security_Subpolicy_Data>
                                 </xsl:if>
                             </xsl:for-each>
                              <!--</ExistingSubs>-->
                         </wd:Domain_Security_Policy_Data>
                        </xsl:otherwise>
                         </xsl:choose>
             </xsl:when>
             <xsl:otherwise>
                 <xsl:message select="concat('No changes will be made to ', $dom.name)"/>      
                 <xsl:for-each select="wd:Security_Subpolicy_Data">
                     <xsl:message select="concat('No changes will be made to subdomain ', wd:Domain_Name)"/>  
                 </xsl:for-each>
            </xsl:otherwise>
        </xsl:choose>
            
  
            
            </xsl:otherwise>
        </xsl:choose>
            
        
    </xsl:template>
      

</xsl:stylesheet>