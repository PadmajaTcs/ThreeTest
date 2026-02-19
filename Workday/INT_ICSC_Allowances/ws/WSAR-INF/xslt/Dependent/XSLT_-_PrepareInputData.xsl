<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs"
    version="3.0" expand-text="yes">

    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>

    <xsl:key name="ExceptionMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Duty Station Exceptions Mapping']/wd:Integration_Map_Value_Data"
        use="tokenize(wd:Internal_Value_Data/wd:Text, ' ')"/>

    <xsl:key name="ChildDefaultAllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Child Default Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="Child01AllowanceMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Child 01 Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="ChildOtherAllowanceMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Child Other Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="DisabledChildDefaultAllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Disabled Child Default Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="DisabledChild01AllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Disabled Child 01 Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="DisabledChildOtherAllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Disabled Child Other Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="SpouseAllowanceMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Spouse Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="SecondaryAllowanceMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Secondary Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="Single01AllowanceMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Single 01 Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="SingleOtherAllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Single Other Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="DisabledSingle01AllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Disabled Single 01 Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="DisabledSingleOtherAllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Disabled Single Other Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="Widowed01AllowanceMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Widowed 01 Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="WidowedOtherAllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Widowed Other Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="DisabledWidowed01AllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Disabled Widowed 01 Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>
    <xsl:key name="DisabledWidowedOtherAllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Disabled Widowed Other Allowance Filter']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>

    <xsl:key name="AllowanceUsed" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Allowance Used']/wd:Integration_Map_Value_Data"
        use="wd:External_Value_Data/wd:Text"/>

    <xsl:key name="CountryMap" match="Results/wd:Report_Data/wd:Report_Entry[wd:Country]" use="wd:alpha2Code"/>
    <xsl:variable name="LookupTableRefID" select="Results/wd:Report_Data/wd:Report_Entry/wd:Lookup/wd:ID[@wd:type eq 'Advanced_Lookup_Table_ID']"/>

    <xsl:template match="Results">
        <Allowances>
            <xsl:apply-templates/>
        </Allowances>
    </xsl:template>

    <xsl:template match="Results/root/row[F_DUTY_ID_CODE != '']">
        <xsl:variable name="EffectiveDate" select="EFF_DATE"/>

        <xsl:variable name="GeneralOrNational" select="F_REFX_PCTG_SEQ"/>
        <!--        This need to be used when all ref ids are ready -->
        <xsl:variable name="GeneralOrNationalFilter" select="
                if ($GeneralOrNational eq '2') then
                    'General Service'
                else
                    'National Officer'"/>
        <!--        <xsl:variable name="GeneralOrNationalFilter" select="''"/>-->

        <xsl:variable name="DutyStation" select="F_DUTY_ID_CODE"/>
        <xsl:variable name="DutyStationAlpha2" select="$DutyStation => substring(0, 3)"/>
        <xsl:variable name="Alpha3-FromDutyStation" select="key('CountryMap', $DutyStationAlpha2)/wd:alpha3Code"/>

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
                    $Alpha3-FromDutyStation"/>

        <!-- Filter rule that will be used in the wd:AdvancedFilter -->
        <xsl:variable name="DutyStationIncludeFilter" select="
                if ($ExceptionRule) then
                    $ExceptionRule
                else
                    $Alpha3"/>

        <xsl:variable name="DutyStationInfo" select="
                [$DutyStation, $GeneralOrNationalFilter] => distinct-values() => string-join(' - ')
                "/>

        <Allowance>
            <EffectiveDate>{$EffectiveDate}</EffectiveDate>
            <GeneralOrNational>{$GeneralOrNational}</GeneralOrNational>
            <GeneralOrNationalFilter>{$GeneralOrNationalFilter}</GeneralOrNationalFilter>
            <DutyStation>{$DutyStation}</DutyStation>
            <DutyStationInfo>{$DutyStationInfo}</DutyStationInfo>
            <Alpha2>{$DutyStationAlpha2}</Alpha2>
            <Alpha3>{$Alpha3}</Alpha3>
            <ExceptionRule>{$ExceptionRule}</ExceptionRule>
            <DutyStationIncludeFilter>{$DutyStationIncludeFilter}</DutyStationIncludeFilter>

            <xsl:choose>
                <xsl:when test="FIRST_CHILD_AMT eq '' and OTHER_CHILD_AMT eq ''">

                    <xsl:call-template name="Allowance">
                        <xsl:with-param name="AllowanceTypeUsed" select="'Child Default Allowance'"/>
                        <xsl:with-param name="MapName" select="'ChildDefaultAllowanceMap'"/>
                        <xsl:with-param name="Prefilter" select="$Alpha3"/>
                        <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                        <xsl:with-param name="AmountDefault" select="DEPND_CHILD_AMT => replace(',', '')"/>
                        <xsl:with-param name="GeneralOrNationalFilter" select="$GeneralOrNationalFilter"/>
                    </xsl:call-template>

                    <xsl:call-template name="Allowance">
                        <xsl:with-param name="AllowanceTypeUsed" select="'Disabled Child Default Allowance'"/>
                        <xsl:with-param name="MapName" select="'DisabledChildDefaultAllowanceMap'"/>
                        <xsl:with-param name="Prefilter" select="$Alpha3"/>
                        <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                        <xsl:with-param name="AmountDefault" select="DEPND_CHILD_AMT => replace(',', '')"/>
                        <xsl:with-param name="GeneralOrNationalFilter" select="$GeneralOrNationalFilter"/>
                    </xsl:call-template>

                </xsl:when>
                <xsl:otherwise>

                    <xsl:call-template name="Allowance">
                        <xsl:with-param name="AllowanceTypeUsed" select="'Child 01 Allowance'"/>
                        <xsl:with-param name="MapName" select="'Child01AllowanceMap'"/>
                        <xsl:with-param name="Prefilter" select="$Alpha3"/>
                        <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                        <xsl:with-param name="AmountDefault" select="DEPND_CHILD_AMT => replace(',', '')"/>
                        <xsl:with-param name="AmountChild_01_XX" select="FIRST_CHILD_AMT => replace(',', '')"/>
                        <xsl:with-param name="GeneralOrNationalFilter" select="$GeneralOrNationalFilter"/>
                    </xsl:call-template>

                    <xsl:call-template name="Allowance">
                        <xsl:with-param name="AllowanceTypeUsed" select="'Child Other Allowance'"/>
                        <xsl:with-param name="MapName" select="'ChildOtherAllowanceMap'"/>
                        <xsl:with-param name="Prefilter" select="$Alpha3"/>
                        <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                        <xsl:with-param name="AmountDefault" select="
                                (if (OTHER_CHILD_AMT != '') then
                                    OTHER_CHILD_AMT
                                else
                                    DEPND_CHILD_AMT) => replace(',', '')"/>
                        <xsl:with-param name="GeneralOrNationalFilter" select="$GeneralOrNationalFilter"/>
                    </xsl:call-template>

                    <xsl:call-template name="Allowance">
                        <xsl:with-param name="AllowanceTypeUsed" select="'Disabled Child 01 Allowance'"/>
                        <xsl:with-param name="MapName" select="'DisabledChild01AllowanceMap'"/>
                        <xsl:with-param name="Prefilter" select="$Alpha3"/>
                        <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                        <xsl:with-param name="AmountDefault" select="DEPND_CHILD_AMT => replace(',', '')"/>
                        <xsl:with-param name="AmountChild_01_XX" select="FIRST_CHILD_AMT => replace(',', '')"/>
                        <xsl:with-param name="GeneralOrNationalFilter" select="$GeneralOrNationalFilter"/>
                    </xsl:call-template>

                    <xsl:call-template name="Allowance">
                        <xsl:with-param name="AllowanceTypeUsed" select="'Disabled Child Other Allowance'"/>
                        <xsl:with-param name="MapName" select="'DisabledChildOtherAllowanceMap'"/>
                        <xsl:with-param name="Prefilter" select="$Alpha3"/>
                        <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                        <xsl:with-param name="AmountDefault" select="
                                (if (OTHER_CHILD_AMT != '') then
                                    OTHER_CHILD_AMT
                                else
                                    DEPND_CHILD_AMT) => replace(',', '')"/>
                        <xsl:with-param name="AmountChild_01_XX" select="FIRST_CHILD_AMT => replace(',', '')"/>
                        <xsl:with-param name="GeneralOrNationalFilter" select="$GeneralOrNationalFilter"/>
                    </xsl:call-template>

                </xsl:otherwise>
            </xsl:choose>



            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Spouse Allowance'"/>
                <xsl:with-param name="MapName" select="'SpouseAllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="DEPND_SPUSE_AMT => replace(',', '')"/>
                <xsl:with-param name="GeneralOrNationalFilter" select="$GeneralOrNationalFilter"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Secondary Allowance'"/>
                <xsl:with-param name="MapName" select="'SecondaryAllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="SCDRY_DEPND_AMT => replace(',', '')"/>
                <xsl:with-param name="GeneralOrNationalFilter" select="$GeneralOrNationalFilter"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Child 01 Allowance'"/>
                <xsl:with-param name="MapName" select="'Single01AllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="FIRST_CH_SNG_AMT => replace(',', '')"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Child Other Allowance'"/>
                <xsl:with-param name="MapName" select="'SingleOtherAllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="OTHER_CH_SNG_AMT => replace(',', '')"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Disabled Child 01 Allowance'"/>
                <xsl:with-param name="MapName" select="'DisabledSingle01AllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="FIRST_CH_SNG_AMT => replace(',', '')"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Disabled Child Other Allowance'"/>
                <xsl:with-param name="MapName" select="'DisabledSingleOtherAllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="OTHER_CH_SNG_AMT => replace(',', '')"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Child 01 Allowance'"/>
                <xsl:with-param name="MapName" select="'Widowed01AllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="DEPND_CHILD_OFW => replace(',', '')"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Child Other Allowance'"/>
                <xsl:with-param name="MapName" select="'WidowedOtherAllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="OTHER_CH_WID_AMT => replace(',', '')"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Disabled Child 01 Allowance'"/>
                <xsl:with-param name="MapName" select="'DisabledWidowed01AllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="DEPND_CHILD_OFW => replace(',', '')"/>
            </xsl:call-template>

            <xsl:call-template name="Allowance">
                <xsl:with-param name="AllowanceTypeUsed" select="'Disabled Child Other Allowance'"/>
                <xsl:with-param name="MapName" select="'DisabledWidowedOtherAllowanceMap'"/>
                <xsl:with-param name="Prefilter" select="$Alpha3"/>
                <xsl:with-param name="DutyStationIncludeFilter" select="$DutyStationIncludeFilter"/>
                <xsl:with-param name="AmountDefault" select="OTHER_CH_WID_AMT => replace(',', '') => number()"/>
            </xsl:call-template>

        </Allowance>
    </xsl:template>

    <xsl:template name="Allowance">
        <xsl:param name="AllowanceTypeUsed"/>
        <xsl:param name="MapName"/>
        <xsl:param name="Prefilter" select="null"/>
        <xsl:param name="DutyStationIncludeFilter"/>
        <xsl:param name="AmountDefault"/>
        <xsl:param name="AmountChild_01_XX" select="null"/>
        <xsl:param name="GeneralOrNationalFilter" select="''"/>

        <xsl:if test="$AmountDefault or $AmountChild_01_XX">

            <xsl:variable name="AllowanceIncludeFilter" select="key($MapName, 'Include')/wd:External_Value_Data/wd:Text => string-join(' ')"/>
            <xsl:variable name="AllowanceExcludeFilter" select="key($MapName, 'Exclude')/wd:External_Value_Data/wd:Text => string-join(' ')"/>

            <xsl:variable name="AllowanceCombineIncludeFilter"
                select="($DutyStationIncludeFilter, $AllowanceIncludeFilter, $GeneralOrNationalFilter) => string-join(' ') => normalize-space()"/>

            <xsl:element name="{$MapName}">
                <Prefilter>{$Prefilter}</Prefilter>
                <IncludeFilter>{$AllowanceIncludeFilter}</IncludeFilter>
                <ExcludeFilter>{$AllowanceExcludeFilter}</ExcludeFilter>
                <CombineIncludeFilter>{$AllowanceCombineIncludeFilter}</CombineIncludeFilter>

                <Amounts>
                    <xsl:if test="$AmountDefault">
                        <Default>{if ($AmountDefault eq '-1') then 0 else $AmountDefault}</Default>
                    </xsl:if>

                    <xsl:if test="$AmountChild_01_XX">
                        <Child_01_XX>{if ($AmountChild_01_XX eq '-1') then 0 else $AmountChild_01_XX}</Child_01_XX>
                    </xsl:if>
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
                    <xsl:copy-of select="key('AllowanceUsed', $AllowanceTypeUsed)/wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type eq 'Compensation_Plan_ID']"
                        copy-namespaces="false"/>
                </AllowanceUsed>
            </xsl:element>

        </xsl:if>

    </xsl:template>

    <xsl:function name="wd:AdvancedFilter">
        <xsl:param name="String"/>
        <xsl:param name="IncludeFilterTokenize"/>
        <xsl:param name="ExcludeFilterTokenize"/>
        <xsl:param name="Prefilter"/>

        <xsl:choose>
            <!-- Quick Prefilter was added to speed up wd:AdvancedFilter with addional Prefilter logic -->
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

    <xsl:function name="wd:AdvancedFilterOLD">
        <xsl:param name="String"/>
        <xsl:param name="IncludeFilter"/>
        <xsl:param name="ExcludeFilter"/>

        <xsl:variable name="StringTokenize" select="$String => lower-case() => tokenize('_') => distinct-values() => sort()"/>
        <xsl:variable name="IncludeFilterTokenize" select="$IncludeFilter => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>
        <xsl:variable name="ExcludeFilterTokenize" select="$ExcludeFilter => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>

        <xsl:variable name="ContainsAllIncludeFilter" select="
                filter($StringTokenize, function ($i) {
                    $i = $IncludeFilterTokenize
                }) => deep-equal($IncludeFilterTokenize)
                "/>

        <xsl:variable name="ContainsAnyExcludeFilter" select="
                filter($StringTokenize, function ($i) {
                    $i = $ExcludeFilterTokenize
                }) => boolean()
                "/>

        <xsl:sequence>
            <xsl:value-of select="$ContainsAllIncludeFilter and not($ContainsAnyExcludeFilter)"/>
        </xsl:sequence>
    </xsl:function>

    <xsl:function name="wd:ConvertDate">
        <xsl:param name="Date"/>
        <xsl:variable name="Tokens" select="$Date => tokenize('/')"/>

        <xsl:sequence>
            <xsl:value-of select="
                    concat(format-number(number($Tokens[3]), '0000'), '-',
                    format-number(number($Tokens[1]), '00'), '-',
                    format-number(number($Tokens[2]), '00'))"/>
        </xsl:sequence>
    </xsl:function>

</xsl:stylesheet>
