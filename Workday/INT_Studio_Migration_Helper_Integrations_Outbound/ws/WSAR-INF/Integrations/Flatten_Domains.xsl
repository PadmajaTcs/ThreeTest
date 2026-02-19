<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xsd map wd"
    version="3.0">
    <xsl:output indent="yes"/>
    
    <xsl:accumulator name="int.sec.groups" as="map(xsd:string,xsd:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="wd:Integration_System_Security_Group__Unconstrained__Reference/wd:ID[@wd:type='Tenant_Security_Group_ID']/text()">
            <xsl:sequence select="map:put($value,string(.),'')"/>
        </xsl:accumulator-rule>
    </xsl:accumulator>
    
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory" use-accumulators="#all"/>
    
    
    <xsl:template match="/">
        <Permissions>
            <xsl:apply-templates/>
        </Permissions>
    </xsl:template>
    
    <xsl:template match="wd:Domain_Security_Policy_Data">
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Domain_Security_Policy_Data" mode="in-memory">
        <xsl:variable name="domain" select="wd:Domain_Name"/>
      
        <xsl:for-each select="wd:Security_Policy_Permission_Data">
           
            <xsl:variable name="permission" select="wd:Security_Operation_Reference/@wd:Descriptor"/>
       
            <xsl:for-each select="wd:Security_Group_Reference[wd:ID]">
<!--                if sec group is in list of int sys groups-->
        
                <xsl:if test="map:contains(accumulator-after('int.sec.groups'),wd:ID)">
                     <PERM>
                         <DOMAIN><xsl:value-of select="concat($domain,'^',$permission)"/></DOMAIN>
                      
                         <GROUP><xsl:value-of select="wd:ID"/></GROUP>
                     </PERM>
                </xsl:if>
           </xsl:for-each>
        </xsl:for-each>
    </xsl:template>
    
</xsl:stylesheet>