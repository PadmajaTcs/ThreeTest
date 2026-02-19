<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:accumulator name="custobj" as="xs:string" initial-value="''" streamable="yes">
        <xsl:accumulator-rule match="wd:ID[@wd:type='Custom_Object_ID']/text()" select="."/>
    </xsl:accumulator>
    
    <xsl:accumulator name="cust.field"  as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
        <xsl:accumulator-rule match="wd:Instance_for_Test_Verification_Reference/wd:ID[@wd:type='Custom_Field_ID']/text()">
            <xsl:sequence select="map:put($value,accumulator-after('custobj'),string(.))"/>
        </xsl:accumulator-rule>
    </xsl:accumulator>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip" name="field.ids"/>
    
    <xsl:output indent="yes"/>
    
    <xsl:template match="/">
        <wd:Get_Custom_Objects_for_OX_Request>
            <wd:Request_References>
                <xsl:apply-templates/>     
            </wd:Request_References>
           
            
            
        </wd:Get_Custom_Objects_for_OX_Request>
    </xsl:template>
    
    <xsl:template match="wd:Calculated_Field_Data">
        <xsl:apply-templates mode="field.ids"/>
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Custom_Field_ID']" mode="field.ids">
        <!--If this is in the map, return the cust object-->
      <!--  <xsl:if test="map:contains(accumulator-after('cust.field'),.)"></xsl:if>-->
        <wd:Custom_Object_Reference>
            <!--Zero or more repetitions:-->
            <wd:ID wd:type="Custom_Object_ID"><xsl:value-of select="substring-before(.,'_')"/></wd:ID>
        </wd:Custom_Object_Reference>
       <!-- <xsl:copy-of select="."></xsl:copy-of>-->
    </xsl:template>
    
    
</xsl:stylesheet>