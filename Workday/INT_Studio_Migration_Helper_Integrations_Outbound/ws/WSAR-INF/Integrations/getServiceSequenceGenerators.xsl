<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    exclude-result-prefixes="xs map"
    version="3.0">
    
    <xsl:param name="p.web.service.version"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:accumulator name="SeqGenLookup" as="map(xs:string,xs:string)" initial-value="map{}"
        streamable="yes">
        <xsl:accumulator-rule match="wd:Integration_Sequencer_Name/text()"
            select="map:put($value, string(.), '')"/>
    </xsl:accumulator>
    
    
    <xsl:template match="/">
        <wd:root wd:version="{$p.web.service.version}">
            <xsl:apply-templates/>
        </wd:root>
    </xsl:template>
    
    <xsl:template match="wd:Sequence_Generator_Data">
        <xsl:copy-of select="copy-of()[map:contains(accumulator-before('SeqGenLookup'),wd:Sequence_Name)]" />
    </xsl:template>
    
  
    
</xsl:stylesheet>