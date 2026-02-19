<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs" version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:template match="Allowances">
        <LookupTableUpdates>
            <xsl:apply-templates/>
        </LookupTableUpdates>
    </xsl:template>
    
    <xsl:template match="Allowance">
        <xsl:apply-templates>
            <xsl:with-param name="EffectiveDate" select="EffectiveDate" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>
    
    <xsl:template match="node()[contains(name(), 'AllowanceMap')]">
        <xsl:apply-templates>
            <xsl:with-param name="Amounts" select="Amounts" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>
    
    <xsl:template match="node()[contains(name(), 'AllowanceMap')]/LookupTableRefIDs/ID">
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="Amounts" tunnel="yes"/>
        
        <Update>
            <LookupTableID>{.}</LookupTableID>
            <EffectiveDate>{$EffectiveDate}</EffectiveDate>
            <Amounts>
                <Default>{$Amounts/Default}</Default>
            </Amounts>
        </Update>
    </xsl:template>
    
</xsl:stylesheet>
