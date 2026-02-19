<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:od="urn:schemas-microsoft-com:officedata" xmlns:xsd="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:template match="Allowances">
        <Summary>
            <xsl:call-template name="Header"/>
            <xsl:apply-templates/>
        </Summary>
    </xsl:template>

    <xsl:template match="Allowance">
        <xsl:apply-templates>
            <xsl:with-param name="EffectiveDate" select="EffectiveDate" tunnel="yes"/>
            <xsl:with-param name="DutyStation" select="DutyStation" tunnel="yes"/>
            <xsl:with-param name="DutyStationInfo" select="DutyStationInfo" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>
    
    <xsl:template match="node()[contains(name(), 'AllowanceMap')]">
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="DutyStation" tunnel="yes"/>
        <xsl:param name="DutyStationInfo" tunnel="yes"/>
        
        <Row>
            <Status>
                <xsl:choose>
                    <xsl:when test="LookupTableRefIDs/ID">
                        <xsl:text>INFO: Lookup Table found</xsl:text>
                    </xsl:when>
                    <xsl:when test="CombineIncludeFilter">
                        <xsl:text>WARNING: Lookup Table not found</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:text>WARNING: Duty Station not found in exception mapping table or Country not found in Country Summary table</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
            </Status>
            <LookupTableRefIDs>{LookupTableRefIDs/ID => string-join('&#xa;')}</LookupTableRefIDs>
            <EffectiveDate>{$EffectiveDate}</EffectiveDate>
            <Amount>{Amounts/Default}</Amount>
            <DutyStationInfo>{$DutyStationInfo}</DutyStationInfo>
            <CombineIncludeFilter>{CombineIncludeFilter}</CombineIncludeFilter>
            <ExcludeFilter>{ExcludeFilter}</ExcludeFilter>
        </Row>
    </xsl:template>
    
    <xsl:template name="Header">
        
        <Row>
            <Status>Status</Status>
            <LookupTableRefIDs>Lookup Table Ref IDs</LookupTableRefIDs>
            <EffectiveDate>Effective Date</EffectiveDate>
            <Amount>Amount</Amount>
            <DutyStationInfo>Duty Station Info</DutyStationInfo>
            <CombineIncludeFilter>Include Filter</CombineIncludeFilter>
            <ExcludeFilter>Exclude Filter</ExcludeFilter>
        </Row>
        
    </xsl:template>
    
</xsl:stylesheet>
