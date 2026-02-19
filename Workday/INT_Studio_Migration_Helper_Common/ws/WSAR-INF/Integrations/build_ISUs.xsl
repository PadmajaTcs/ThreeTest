<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:guid="java:java.util.UUID" 
    xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="guid" version="3.0">
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.web.service.version"/>
 
 
 <xsl:accumulator name="requested.isus" as="map(xs:string, xs:string)" initial-value="map{}" streamable="yes">
     <xsl:accumulator-rule match="wd:System_User_Reference/wd:ID/text()">
         <xsl:sequence select="map:put($value,string(.),'')"></xsl:sequence>
     </xsl:accumulator-rule>
 </xsl:accumulator>
 
    <xsl:accumulator name="returned.isus" as="map(xs:string, xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="wd:User_Name/text()">
            <xsl:sequence select="map:put($value,string(.),'')"></xsl:sequence>
        </xsl:accumulator-rule>
    </xsl:accumulator>
 
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy" exclude-result-prefixes="env"/>
    <xsl:mode streamable="no" name="in-memory" exclude-result-prefixes="env"/>
    
   <!-- <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
            <xsl:apply-templates/>
        </wd:root>
    </xsl:template>-->
    
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}">
            
         <xsl:apply-templates/>
            
            <xsl:variable name="map" select="accumulator-after('requested.isus')"/>
            <xsl:variable name="map.ret" select="accumulator-after('returned.isus')"/>
            
         <!--   <Requested>-->
              
                <xsl:for-each select="map:keys($map)">
                    <!--<key><xsl:value-of select="."/></key>-->
                    <xsl:if test="map:contains($map.ret,.)=false()">
                        <wd:Integration_System_User_Data>
                            <wd:Integration_System_Reference>
                                <wd:ID wd:type="Integration_System_ID">DUMMY</wd:ID>
                            </wd:Integration_System_Reference>
                            <wd:User_Name><xsl:value-of select="."/></wd:User_Name>
                            <wd:Password><xsl:value-of select="concat('A-a',guid:randomUUID())"/></wd:Password>
                            <wd:Require_New_Password_At_Next_Sign_In>0</wd:Require_New_Password_At_Next_Sign_In>
                            <wd:Session_Timeout_Minutes>0</wd:Session_Timeout_Minutes>
                            <wd:Do_Not_Allow_UI_Sessions>0</wd:Do_Not_Allow_UI_Sessions>
                        </wd:Integration_System_User_Data>
                    </xsl:if>
                </xsl:for-each>
            <!--</Requested>-->
            
        <!--    <Returned>
               
                <xsl:for-each select="map:keys($map.ret)">
                    <key><xsl:value-of select="."/></key>
                </xsl:for-each>
            </Returned>-->
        </wd:root>
        
     <!--   <xsl:template match="wd:System_User_Reference | wd:Integration_System_User_Reference">
            <!-\-    Create dummy record for ISUs that have been found in the same security groups
        but who are not attached to an integration and therefore do not appear in Get_Integration_System_Users-\->
            <wd:Integration_System_User_Data>
                <!-\-<wd:User_Name><xsl:value-of select="concat(wd:ID[@wd:type='WorkdayUserName'],$security.prefix)"/></wd:User_Name>-\->
                <wd:User_Name><xsl:value-of select="wd:ID[@wd:type='WorkdayUserName']"/></wd:User_Name>
                <wd:Password><xsl:value-of select="concat('A-a',guid:randomUUID())"/></wd:Password>
                <wd:Require_New_Password_At_Next_Sign_In>0</wd:Require_New_Password_At_Next_Sign_In>
                <wd:Session_Timeout_Minutes>0</wd:Session_Timeout_Minutes>
                <wd:Do_Not_Allow_UI_Sessions>0</wd:Do_Not_Allow_UI_Sessions>
            </wd:Integration_System_User_Data>
        </xsl:template>-->
        
    </xsl:template>
    
    
    <xsl:template match="wd:Integration_System_User_Data">
     
        <xsl:apply-templates select="copy-of()[wd:User_Name]" mode="in-memory"/>    
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_User_Data" mode="in-memory">
        <wd:Integration_System_User_Data>
            <xsl:apply-templates mode="copy"/>
        </wd:Integration_System_User_Data>
        
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Reference" mode="copy">
        <wd:Integration_System_Reference>
            <xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
        </wd:Integration_System_Reference>
    </xsl:template>
    
    <xsl:template match="wd:User_Name" mode="copy">
        <xsl:copy-of select="."/>
        <!--<wd:User_Name>
            <xsl:copy-of select="concat(.,$security.prefix)"/>
        </wd:User_Name>
        -->
        <wd:Password><xsl:value-of select="concat('A-a',guid:randomUUID())"/>     </wd:Password>
        
    </xsl:template>
    
    
    <xsl:template match="wd:Identity_Provider_Public_Key_Reference" mode="copy">
        <wd:Identity_Provider_Public_Key_Reference>
            <xsl:copy-of select="wd:ID[@wd:type='Certificate_ID']"/>
        </wd:Identity_Provider_Public_Key_Reference>
    </xsl:template>
    
  
</xsl:stylesheet>
