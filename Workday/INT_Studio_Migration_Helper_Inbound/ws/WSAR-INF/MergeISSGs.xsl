<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="xs env"
    version="3.0">
    
  <!--  <xsl:accumulator name="sec.group.users" as="map(xs:string,xs:string)" initial-value="map{}"
        streamable="yes">
        <xsl:accumulator-rule match="wd:Integration_System_Security_Group__Unconstrained_/wd:Integration_System_Security_Group__Unconstrained__Data/wd:Integration_System_User_Reference/wd:ID[@wd:type='WorkdayUserName']/text()"
            select="map:put($value, string(.), '')"/>
    </xsl:accumulator>-->
    
   
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" exclude-result-prefixes="#all" use-accumulators="#all"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy" exclude-result-prefixes="#all"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip" name="in-memory" exclude-result-prefixes="#all" use-accumulators="#all"/>
    
    
    <!--For each item in Inbound 
    If it already exists, add inbound children
    If not, copy inbound
    -->
    
    
    <xsl:template match="ISSGs">
        <wd:root>
            <xsl:iterate select="*">
                <xsl:param name="existing" as="item()?"/>
 
                <xsl:choose>
                    <xsl:when test="self::root">
                        <xsl:copy-of select="@*"/>
                        <xsl:next-iteration>
                            <xsl:with-param name="existing" select="snapshot()"/>
                        </xsl:next-iteration>
                        
                    </xsl:when>
                    
                    
                    <xsl:otherwise>
                        
                        <xsl:apply-templates select=".">
                            <xsl:with-param name="existing" select="$existing" tunnel="yes"/>
                        </xsl:apply-templates>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:iterate>
        </wd:root>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Security_Group__Unconstrained__Data">

       <!-- <xsl:param name="inbound" tunnel="yes"/>
        <XZ><xsl:copy-of select="$inbound"></xsl:copy-of></XZ>-->
      <xsl:apply-templates select="copy-of()" mode="in-memory"/>
     <!--   <xsl:for-each select="map:keys(accumulator-after('sec.group.users'))">
            <Key><xsl:value-of select="."/></Key>
        </xsl:for-each>-->
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Security_Group__Unconstrained__Data" mode="in-memory">
        <xsl:param name="existing" tunnel="yes"/>
        
        <!--Only copy if it's in inbound-->
        <xsl:variable name="group.id" select="@wd:ID"/>
        <xsl:variable name="existing.group" select="$existing/wd:Response_Data/wd:Integration_System_Security_Group__Unconstrained_/wd:Integration_System_Security_Group__Unconstrained__Data[@wd:ID=$group.id]"/>
        <xsl:variable name="existing.group.name" select="$existing.group/wd:Name"/>
        
     
        
       <!-- <Checking><xsl:value-of select="$group.id"/></Checking>-->
       <!-- <X><xsl:copy-of select="$existing/wd:Response_Data"></xsl:copy-of></X>-->
        
        <xsl:choose>
            <xsl:when test="$existing.group">
                <wd:Integration_System_Security_Group__Unconstrained__Data wd:ID="{$group.id}">
                  <!--  <xsl:copy-of select="child::*[name()!='wd:Integration_System_User_Reference']"/>
                    <!-\-Copy all existing users in group-\->
                    <xsl:for-each select="wd:Integration_System_User_Reference">
                        <wd:Integration_System_User_Reference>
                            <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
                        </wd:Integration_System_User_Reference>
                    </xsl:for-each>-->
                    
                   
                        <xsl:copy-of select="$existing.group/child::*"/>
                    
                    
                    <!--Output children from inbound that aren't already here-->
            
                    
                    <xsl:for-each select="wd:Integration_System_User_Reference">
                        
                        <xsl:variable name="username" select="wd:ID[@wd:type='WorkdayUserName']"/>
                        <!-- <Check><xsl:value-of select="$username"/></Check>-->
                        
                        <xsl:if test="not($existing.group/wd:Integration_System_User_Reference[wd:ID[@wd:type='WorkdayUserName']=$username])">
                            <xsl:copy-of select="."/>
                            <xsl:message select="concat($username, ' added to ',$existing.group.name, ' (',$group.id, ')')"/>
                        </xsl:if>
                        
                    </xsl:for-each>
                    
                    
                </wd:Integration_System_Security_Group__Unconstrained__Data>
            </xsl:when>
            <xsl:otherwise>
                <xsl:copy-of select="."/>
            </xsl:otherwise>
        </xsl:choose>
        
      
    </xsl:template>
    
  
</xsl:stylesheet>