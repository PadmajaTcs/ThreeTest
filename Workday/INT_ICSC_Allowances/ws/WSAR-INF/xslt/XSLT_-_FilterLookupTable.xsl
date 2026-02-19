<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs"
    version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:key name="FilterMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[contains(wd:Integration_Map_Name, 'Filter')]/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    
    <xsl:template match="Results/wd:Report_Data">
        
        <xsl:variable name="IncludeFilter" select="key('FilterMap', 'Include')/wd:External_Value_Data/wd:Text => string-join(' ') => normalize-space() => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>
        <xsl:variable name="ExcludeFilter" select="key('FilterMap', 'Exclude')/wd:External_Value_Data/wd:Text => string-join(' ') => normalize-space() => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>
        
        <xsl:copy>
            <xsl:apply-templates>
                <xsl:with-param name="IncludeFilter" select="$IncludeFilter" tunnel="yes"/>
                <xsl:with-param name="ExcludeFilter" select="$ExcludeFilter" tunnel="yes"/>
            </xsl:apply-templates>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="wd:Report_Entry">
        
        <xsl:param name="IncludeFilter" tunnel="yes"/>
        <xsl:param name="ExcludeFilter" tunnel="yes"/>
        <xsl:variable name="LookupTableRefID" select="./wd:Lookup/wd:ID[@wd:type eq 'Advanced_Lookup_Table_ID']"/>
        
        <!-- <Dubug>
            <IncludeFilter>{$IncludeFilter}</IncludeFilter>
            <IncludeFilter>{$ExcludeFilter}</IncludeFilter>
            <LookupTableRefID>{$LookupTableRefID}</LookupTableRefID>
        </Dubug> -->
        
        <xsl:if test="wd:AdvancedFilter_ForLookupTable($LookupTableRefID, $IncludeFilter, $ExcludeFilter) = 'true'">
                <xsl:copy-of select="."/>
        </xsl:if>
        
    </xsl:template>
    
    <xsl:function name="wd:AdvancedFilter_ForLookupTable">
        <xsl:param name="String"/>
        <xsl:param name="IncludeFilterTokenize"/>
        <xsl:param name="ExcludeFilterTokenize"/>
        
        <xsl:variable name="StringTokenize" select="$String => lower-case() => tokenize('_') => distinct-values() => sort()"/>
 
        <xsl:variable name="ContainsAnyIncludeFilter" select="
            filter($StringTokenize, function ($i) {
            $i = $IncludeFilterTokenize
            }) => empty() => not()
            "/>
        
        <xsl:variable name="ContainsAllExcludeFilter" select="
            filter($StringTokenize, function ($i) {
            $i = $ExcludeFilterTokenize
            }) => deep-equal($ExcludeFilterTokenize)
            "/>
        
        <xsl:sequence>
            <xsl:value-of select="$ContainsAnyIncludeFilter and not($ContainsAllExcludeFilter)"/>
        </xsl:sequence>
    </xsl:function>
    
</xsl:stylesheet>
