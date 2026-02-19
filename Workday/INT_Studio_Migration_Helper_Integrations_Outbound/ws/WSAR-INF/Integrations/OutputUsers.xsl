<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    exclude-result-prefixes="xsd"
    version="3.0">
    <!-- xxxx -->
   <xsl:output indent="yes"/>
    
    <xsl:accumulator name="intsys" as="xsd:string" initial-value="''" streamable="yes">
       <!-- <xsl:accumulator-rule match="wd:Integration_System_User_Data" select="''"/>-->
       <!-- <xsl:accumulator-rule match="wd:Integration_System_User_Data/wd:Integration_System_Reference" select="@wd:Descriptor"/>
        <xsl:accumulator-rule match="wd:ID[@wd:type='Integration_System_ID']/text()" select="concat($value,' ^ ',.)"/>-->
        <xsl:accumulator-rule match="INTSYS_ID/text()" select="."/>
        <xsl:accumulator-rule match="INTSYS_NAME/text()" select="concat($value,'|',.)"/>
    </xsl:accumulator>
    
    <xsl:accumulator name="users.map" as="map(xsd:string,xsd:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="ISU_NAME/text()">
            <xsl:variable name="int.sys" select="accumulator-before('intsys')"/>
            <xsl:sequence select="map:put($value,string(.),$int.sys)"/>
        </xsl:accumulator-rule> 
    </xsl:accumulator>
    
  <xsl:accumulator name="sec.group" as="xsd:string" initial-value="''" streamable="yes">
      <xsl:accumulator-rule match="wd:Integration_System_Security_Group__Unconstrained__Reference" select="@wd:Descriptor"/>
      <xsl:accumulator-rule match="wd:ID[@wd:type='Tenant_Security_Group_ID']/text()" select="concat($value,'*',.)"/>
  </xsl:accumulator>
    
    
    <xsl:accumulator name="extra.users.map" as="map(xsd:string,xsd:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="wd:ID[@wd:type='WorkdayUserName']/text()">
            <xsl:variable name="key" select="string(.)"/>
            <xsl:variable name="map" select="accumulator-before('users.map')"/>
            <xsl:variable name="intsys" as="xsd:string" select="if(map:contains($map,$key)) then map:get($map,$key) else 'NONE|NONE'"/>
                    
            <xsl:variable name="new.key" select="concat($key,'|',$intsys)"/>
            <xsl:variable name="old.value" select="if(map:contains($value,$new.key)) then concat(map:get($value,$new.key),',') else ''"/>
           
            <xsl:variable name="sec.group" select="accumulator-before('sec.group')"/>
            <xsl:variable name="new.value" select="concat($old.value,$sec.group)"/>
            <xsl:sequence select="map:put($value,$new.key,$new.value)"/>
        </xsl:accumulator-rule> 
    </xsl:accumulator>
    
    
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/">
        <Users>
            <xsl:apply-templates/>
            <xsl:variable name="map" select="accumulator-after('extra.users.map')"/>
            <xsl:for-each select="map:keys($map)">
                <xsl:variable name="key" select="tokenize(.,'\|')"/>
                <ISU>
                    <UserName><xsl:value-of select="$key[1]"/></UserName>
                    <Test><xsl:value-of select="."/></Test>
                    <IntSysID><xsl:value-of select="$key[2]"/></IntSysID>
                    <IntSysName><xsl:value-of select="$key[3]"/></IntSysName>
                    <xsl:for-each select="tokenize(map:get($map,.),',')">
                        <SecGroup>
                            <xsl:attribute name="id" select="substring-after(.,'*')"/>
                            <xsl:value-of select="substring-before(.,'*')"/></SecGroup>
                    </xsl:for-each>
                </ISU>
            </xsl:for-each>
        </Users>
    </xsl:template>
    
  
    
</xsl:stylesheet>