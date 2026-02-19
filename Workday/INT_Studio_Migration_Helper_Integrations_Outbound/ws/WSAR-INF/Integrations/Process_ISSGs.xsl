<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xsd"
    version="3.0">
    
    
    <xsl:accumulator name="domain" as="xsd:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="DOMAIN/text()" select="."/>
    </xsl:accumulator>
    <!--
    keyed on sec group
    value = ^ separated domain&perm-->
    <xsl:accumulator name="issg.map" as="map(xsd:string,xsd:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="GROUP/text()">
            <xsl:variable name="key" select="string(.)"/>
            
            <xsl:variable name="old.value" as="xsd:string" select="if(map:contains($value,$key)) then concat(map:get($value,$key),',') else ''"/>
            
            <xsl:variable name="new.value" select="concat($old.value,accumulator-before('domain'))"/>
            
            <xsl:sequence select="map:put($value,$key,$new.value)"/>
        </xsl:accumulator-rule> 
    </xsl:accumulator>
    
    
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    
    <xsl:template match="/">
        <xsl:apply-templates/>
        <xsl:variable name="map" select="accumulator-after('issg.map')"/>
        
        <ISSGs>
            <xsl:for-each select="map:keys($map)">
                <ISSG>
                    <ID><xsl:value-of select="."/></ID>
                    <Val><xsl:value-of select="map:get($map,.)"/></Val>
                </ISSG>
            </xsl:for-each>
        </ISSGs>
    
    </xsl:template>
</xsl:stylesheet>