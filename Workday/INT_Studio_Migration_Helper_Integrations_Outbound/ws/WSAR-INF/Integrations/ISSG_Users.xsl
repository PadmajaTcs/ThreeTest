<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet"
    exclude-result-prefixes="xsd map wd"
    version="3.0">
    <xsl:output indent="yes"/>
    
    <xsl:accumulator name="issg" as="xsd:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="ISSG/ID/text()" select="."/>
    </xsl:accumulator>
    
    <!--Key on ISU, value of all groups they are in-->
   
    <xsl:accumulator name="issg.map" as="map(xsd:string,xsd:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="Val/text()">
            <xsl:variable name="key" select="accumulator-before('issg')"/>
             
            <xsl:sequence select="map:put($value,$key,string(.))"/>
        </xsl:accumulator-rule> 
    </xsl:accumulator>
    
 
    
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/">
    
         
                
            <xsl:apply-templates/>
                
     
        
    </xsl:template>
    
  
    <xsl:template match="ISU">
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="ISU" mode="in-memory">
        <xsl:variable name="user.name" select="UserName"/>
       
            <xsl:variable name="int.sys" select="IntSysID"/>
            
            <xsl:variable name="map" select="accumulator-after('issg.map')"/>
            
            <xsl:for-each select="SecGroup">
                <xsl:variable name="group.name" select="."/>
                <xsl:variable name="group.id" select="@id"/>
                <xsl:variable name="lookup" select="map:get($map,$group.id)"/>
           
                <xsl:if test="not($lookup)">
                    <xsl:variable name="style" select="if (position()=1) then 's77' else 's78'"/>
                    
                     
                                <xsl:value-of select="$int.sys"/>
                           
                                <xsl:value-of select="$user.name"/>
                           
                                <xsl:value-of select="$group.name"/>
                          
                </xsl:if>
                
                <xsl:for-each select="tokenize($lookup,',')">
                    <xsl:variable name="style" select="if (position()=1) then 's77' else 's78'"/>
                 
                            <Data ss:Type="String">
                                <xsl:value-of select="$int.sys"/>
                            </Data>
                           
                            <Data ss:Type="String">
                                <xsl:value-of select="$user.name"/>
                            </Data>
                         
                            <Data ss:Type="String">
                                <xsl:value-of select="$group.name"/>
                            </Data>
                            
                            <Data ss:Type="String">
                                <xsl:value-of select="substring-before(.,'^')"/>
                            </Data>
                           
                            <Data ss:Type="String">
                                <xsl:value-of select="substring-after(.,'^')"/>
                            </Data>
                           
                </xsl:for-each>
            </xsl:for-each>
        
    </xsl:template>
     <!--  Output all users-->
    
</xsl:stylesheet>