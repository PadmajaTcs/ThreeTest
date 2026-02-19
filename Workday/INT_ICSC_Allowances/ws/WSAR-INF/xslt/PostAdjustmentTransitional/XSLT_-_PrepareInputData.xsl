<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" version="3.0"
    expand-text="yes">

    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>

    <xsl:key name="ExceptionMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Duty Station Exceptions Mapping']/wd:Integration_Map_Value_Data"
        use="tokenize(wd:Internal_Value_Data/wd:Text, ' ')"/>

    <xsl:key name="PostAdjustmentTransitionalAllowanceMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Post Adjustment Transitional']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>

    <xsl:key name="AllowanceUsed" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Allowance Used']/wd:Integration_Map_Value_Data" use="wd:External_Value_Data/wd:Text"/>

    <xsl:key name="CountryMap" match="Results/wd:Report_Data/wd:Report_Entry[wd:Country]" use="wd:Country/@wd:Descriptor"/>

    <xsl:variable name="LookupTableRefIDOLD" select="Results/wd:Report_Data/wd:Report_Entry/wd:Lookup/wd:ID[@wd:type eq 'Advanced_Lookup_Table_ID']"/>
    <xsl:variable name="LookupTableRefID" select="Results/wd:Lookup_Table/wd:Advanced_Lookup_Table/wd:Advanced_Lookup_Table_Reference/wd:ID[@wd:type eq 'Advanced_Lookup_Table_ID']"/>


    <xsl:template match="Results">
        <Allowances>
            <xsl:apply-templates/>
        </Allowances>
    </xsl:template>

    <xsl:template match="Results/root/dataroot/dataXML">
        <xsl:variable name="AsOfDate" select="asofdate => wd:ConvertDate()"/>
        <xsl:variable name="PTAEffectiveDate" select="PTA_Eff_date => wd:ConvertDate()"/>

        <xsl:variable name="EffectiveDate" select="
                if (PTA_Eff_date != '') then
                    $PTAEffectiveDate
                else
                    $AsOfDate"/>

        <xsl:variable name="PTAllow" select="
                if (PTAllow != '') then
                    PTAllow
                else
                    '-1'"/>

        <xsl:variable name="DutyStation" select="dsid"/>

        <xsl:variable name="Country" select="country"/>
        <xsl:variable name="FullCountry" select="originalcount => normalize-space()"/>
        <xsl:variable name="Alpha3-FromCountryMap" select="key('CountryMap', $Country)/wd:alpha3Code"/>

        <xsl:variable name="ExceptionRuleWithISO" select="key('ExceptionMap', $DutyStation)/wd:External_Value_Data/wd:Text"/>
        <xsl:variable name="ExceptionRule" select="$ExceptionRuleWithISO => replace('ISO-', '')"/>
        <xsl:variable name="Alpha3-FromExceptionRule">
            <xsl:analyze-string select="$ExceptionRuleWithISO" regex="(^|_)ISO-([^\s]*)">

                <xsl:matching-substring>
                    <xsl:value-of select="regex-group(2)"/>
                </xsl:matching-substring>

            </xsl:analyze-string>
        </xsl:variable>

        <xsl:variable name="Alpha3" select="
                if ($ExceptionRule) then
                    $Alpha3-FromExceptionRule
                else
                    if
                    ($Alpha3-FromCountryMap) then
                        $Alpha3-FromCountryMap
                    else
                        'XXX - No Mapping'"/>

        <!-- Filter rule that will be used in the wd:AdvancedFilter -->
        <xsl:variable name="DutyStationIncludeFilter" select="
                if ($ExceptionRule) then
                    $ExceptionRule
                else
                    $Alpha3"/>

        <xsl:variable name="DutyStationInfo" select="
                [$DutyStation, $Country, $FullCountry] => distinct-values() => string-join(' - ')
                "/>

        <Allowance>
            <AsOfDate>{$AsOfDate}</AsOfDate>
            <PTA_EffectiveDate>{$PTAEffectiveDate}</PTA_EffectiveDate>
            <EffectiveDate>{$EffectiveDate}</EffectiveDate>

            <DutyStation>{$DutyStation}</DutyStation>
            <DutyStationInfo>{$DutyStationInfo}</DutyStationInfo>
            <Alpha3>{$Alpha3}</Alpha3>
            <ExceptionRule>{$ExceptionRule}</ExceptionRule>
            <DutyStationIncludeFilter>{$DutyStationIncludeFilter}</DutyStationIncludeFilter>

            <PTA_Allow>{$PTAllow}</PTA_Allow>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Post Adjustment Transitional Allowance'"/>
                <xsl:with-param name="MapName" select="'PostAdjustmentTransitionalAllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountYES" select="$PTAllow => replace(',', '') => xs:decimal() div 100"/>
            </xsl:call-template>

        </Allowance>
    </xsl:template>

    <xsl:template name="Allowance">
        <xsl:param name="AllowanceTypeUsed"/>
        <xsl:param name="MapName"/>
        <xsl:param name="Prefilter" select="null"/>
        <xsl:param name="DutyStationIncludeFilter"/>
        <xsl:param name="AmountYES"/>

        <xsl:variable name="AllowanceIncludeFilter" select="key($MapName, 'Include')/wd:External_Value_Data/wd:Text => string-join(' ')"/>
        <xsl:variable name="AllowanceExcludeFilter" select="key($MapName, 'Exclude')/wd:External_Value_Data/wd:Text => string-join(' ')"/>

        <xsl:variable name="AllowanceCombineIncludeFilter" select="($DutyStationIncludeFilter, $AllowanceIncludeFilter) => string-join(' ') => normalize-space()"/>

        <xsl:element name="{$MapName}">
            <Prefilter>{$Prefilter}</Prefilter>
            <IncludeFilter>{$AllowanceIncludeFilter}</IncludeFilter>
            <ExcludeFilter>{$AllowanceExcludeFilter}</ExcludeFilter>
            <CombineIncludeFilter>{$AllowanceCombineIncludeFilter}</CombineIncludeFilter>

            <Amounts>
                <YES>{$AmountYES}</YES>
            </Amounts>

            <LookupTableRefIDs>
                <xsl:variable name="IncludeFilterTokenize" select="$AllowanceCombineIncludeFilter => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>
                <xsl:variable name="ExcludeFilterTokenize" select="$AllowanceExcludeFilter => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>

                <xsl:for-each select="
                        $LookupTableRefID => filter(function ($RefId) {
                            wd:AdvancedFilter($RefId, $IncludeFilterTokenize, $ExcludeFilterTokenize, $Prefilter)
                        })">
                    <ID>{.}</ID>
                </xsl:for-each>
            </LookupTableRefIDs>
            <AllowanceUsed>
                <xsl:copy-of select="key('AllowanceUsed', $AllowanceTypeUsed)/wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type eq 'Compensation_Plan_ID']" copy-namespaces="false"/>
            </AllowanceUsed>
        </xsl:element>


    </xsl:template>

    <xsl:function name="wd:AdvancedFilter">
        <xsl:param name="String"/>
        <xsl:param name="IncludeFilterTokenize"/>
        <xsl:param name="ExcludeFilterTokenize"/>
        <xsl:param name="Prefilter"/>

        <xsl:choose>
            <!-- Prefilter was added to speed up wd:AdvancedFilter with additional Prefilter logic -->
            <xsl:when test="contains($String, $Prefilter)">
                <xsl:variable name="StringTokenize" select="$String => lower-case() => tokenize('_') => distinct-values() => sort()"/>

                <xsl:variable name="ContainsAllIncludeFilter" select="
                        filter($StringTokenize, function ($i) {
                            $i = $IncludeFilterTokenize
                        }) => deep-equal($IncludeFilterTokenize)
                        "/>

                <xsl:variable name="ContainsAnyExcludeFilter" select="
                        filter($StringTokenize, function ($i) {
                            $i = $ExcludeFilterTokenize
                        }) => empty() => not()
                        "/>

                <xsl:sequence>
                    <xsl:value-of select="$ContainsAllIncludeFilter and not($ContainsAnyExcludeFilter)"/>
                </xsl:sequence>
            </xsl:when>
            <xsl:otherwise>
                <xsl:sequence>
                    <xsl:value-of select="false()"/>
                </xsl:sequence>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

    <xsl:function name="wd:ConvertDate">
        <xsl:param name="Date"/>
        <xsl:variable name="Tokens" select="$Date => tokenize('/')"/>

        <xsl:variable name="GetMonth">
            <Month name="jan">01</Month>
            <Month name="feb">02</Month>
            <Month name="mar">03</Month>
            <Month name="apr">04</Month>
            <Month name="may">05</Month>
            <Month name="jun">06</Month>
            <Month name="jul">07</Month>
            <Month name="aug">08</Month>
            <Month name="sep">09</Month>
            <Month name="oct">10</Month>
            <Month name="nov">11</Month>
            <Month name="dec">12</Month>
        </xsl:variable>

        <xsl:sequence>
            <xsl:value-of select="
                    concat(format-number(number($Tokens[3]), '0000'), '-',
                    $GetMonth/Month[@name = lower-case($Tokens[2])], '-',
                    format-number(number($Tokens[1]), '00'))"/>
        </xsl:sequence>
    </xsl:function>

    <xsl:function name="wd:LastDayOfPreviousMonth">
        <xsl:param name="Date"/>
        <xsl:variable name="Tokens" select="$Date => tokenize('-')"/>

        <xsl:text>{xs:date($Tokens[1] || '-' || $Tokens[2] || '-01') - xs:dayTimeDuration('P1D')}</xsl:text>
    </xsl:function>

</xsl:stylesheet>
