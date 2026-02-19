<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs"
    version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:key name="ExceptionMap" match="wd:Integration_Map_Data/wd:Integration_Map_Value_Data" use="tokenize(wd:Internal_Value_Data/wd:Text, ' ')"/>
    <xsl:key name="CountryMap" match="Results/wd:Report_Data/wd:Report_Entry" use="wd:alpha2Code"/>
    
    <xsl:template match="Results/root/row[F_DUTY_ID_CODE != ''][last()]">
        <xsl:variable name="DutyStation" select="F_DUTY_ID_CODE"/>
        <xsl:variable name="DutyStationAlpha2" select="$DutyStation => substring(0, 3)"/>
        <xsl:variable name="DutyStationAlpha3" select="key('CountryMap', $DutyStationAlpha2)/wd:alpha3Code"/>
        <xsl:variable name="ExceptionRule" select="key('ExceptionMap', $DutyStation)/wd:External_Value_Data/wd:Text"/>
        
        <Allowance>
            <EffectiveDate>{EFF_DATE}</EffectiveDate>
            <DutyStation>{$DutyStation}</DutyStation>
            <Alpha2>{$DutyStationAlpha2}</Alpha2>
            <Alpha3>{$DutyStationAlpha3}</Alpha3>
            <ExceptionRule>{$ExceptionRule}</ExceptionRule>
            <Filter>{if ($ExceptionRule) then $ExceptionRule else $DutyStationAlpha3}</Filter>
            <ChildAmount>{DEPND_CHILD_AMT}</ChildAmount>
            <SpouseAmount>{DEPND_SPUSE_AMT}</SpouseAmount>
            <SecondaryDependent>{SCDRY_DEPND_AMT}</SecondaryDependent>
            <NormalFirstChild>{FIRST_CHILD_AMT}</NormalFirstChild>
            <NormalOtherChild>{OTHER_CHILD_AMT}</NormalOtherChild>
            <SingleFirstChild>{FIRST_CH_SNG_AMT}</SingleFirstChild>
            <SingleOtherChild>{OTHER_CH_SNG_AMT}</SingleOtherChild>
            <WidowedFirstChild>{DEPND_CHILD_OFW}</WidowedFirstChild>
            <WidowedOtherChild>{OTHER_CH_WID_AMT}</WidowedOtherChild>
        </Allowance>
    </xsl:template>
</xsl:stylesheet>
