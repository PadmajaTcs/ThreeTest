<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs" version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="AllowanceUsed" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:template match="Allowances">
        <root>
            <xsl:apply-templates/>
        </root>
    </xsl:template>
    
    <xsl:template match="Allowance">
        <xsl:apply-templates>
            <xsl:with-param name="EffectiveDate" select="EffectiveDate" tunnel="yes"/>
            <xsl:with-param name="Alpha3" select="Alpha3" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>
    
    <xsl:template match="node()[contains(name(), 'AllowanceMap') and LookupTableRefIDs/ID]">
        <xsl:apply-templates mode="AllowanceUsed">
            <xsl:with-param name="ParentNode" select="." tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>
    
    <xsl:template match="AllowanceUsed/wd:ID" mode="AllowanceUsed">
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="Alpha3" tunnel="yes"/>
        <xsl:param name="ParentNode" tunnel="yes"/>
        
        <xsl:variable name="DutyStations">
            <xsl:analyze-string select="$ParentNode/LookupTableRefIDs/ID => string-join('_')" regex="(^|_)DS-([^_]*)">
                <!-- Diffrent soulution: do not allow duty station at the beginning: regex="[/^|_]DS-([^_]*)" -->
                
                <xsl:matching-substring>
                    <DutyStation>
                        <xsl:value-of select="regex-group(2)"/>
                    </DutyStation>
                </xsl:matching-substring>
                
            </xsl:analyze-string>
        </xsl:variable>
        
        <row>
            <Effective_Date>{$EffectiveDate}</Effective_Date>
            <Allowance_Plan_Data>
                <Allowance_Plan_Reference>{.}</Allowance_Plan_Reference>
                <Plan_Type>Calculated Plan</Plan_Type>
                <Country>{$Alpha3}</Country>
                <DebugDutyStation>{$ParentNode/LookupTableRefIDs/ID => string-join('_')}</DebugDutyStation>
                <Duty_Stations>{$DutyStations/DutyStation => string-join(',')}</Duty_Stations>
            </Allowance_Plan_Data>
        </row>
    </xsl:template>
    
</xsl:stylesheet>
