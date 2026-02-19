<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" version="3.0"
    expand-text="yes">

    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="BasepayPlan" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="CalculatedPlan" streamable="no" on-no-match="shallow-skip"/>

    <xsl:key name="IncludeFilter"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Compensation Plans Include Filter']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type eq 'Compensation_Plan_ID']"/>
    <xsl:key name="ExcluedeFilter"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Compensation Plans Exclude Filter']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type eq 'Compensation_Plan_ID']"/>

    <xsl:key name="ISOAlpha3Mapping" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'ISOAlpha3 Mapping']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Text"/>
    <xsl:variable name="ISOAlpha3MappingDefaultValue" select="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'ISOAlpha3 Mapping']/wd:Default_Value_Data/wd:Text"/>

    <xsl:key name="ISOAlpha3WithDSCodeMapping"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'ISOAlpha3WithDSCode Mapping']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Text"/>
    <xsl:variable name="ISOAlpha3WithDSCodeMappingDefaultValue" select="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'ISOAlpha3WithDSCode Mapping']/wd:Default_Value_Data/wd:Text"/>

    <xsl:key name="ISOAlpha3WithDSNameMapping"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'ISOAlpha3WithDSName Mapping']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Text"/>
    <xsl:variable name="ISOAlpha3WithDSNameMappingDefaultValue" select="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'ISOAlpha3WithDSName Mapping']/wd:Default_Value_Data/wd:Text"/>

    <xsl:key name="CompensationGradeProfileIncludeMapping"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'CompensationGradeProfileInclude Mapping']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type eq 'Compensation_Grade_Profile_ID']"/>
    <xsl:variable name="CompensationGradeProfileIncludeMappingDefaultValue"
        select="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'CompensationGradeProfileIncluede Mapping']/wd:Default_Value_Data/wd:Text"/>
    <xsl:key name="CompensationGradeProfileExcludeMapping"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'CompensationGradeProfileExclude Mapping']/wd:Integration_Map_Value_Data/wd:External_Value_Data/wd:Text"
        use="../../wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type eq 'Compensation_Grade_Profile_ID']"/>
    <xsl:variable name="CompensationGradeProfileExcludeMappingDefaultValue"
        select="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'CompensationGradeProfileExclude Mapping']/wd:Default_Value_Data/wd:Text"/>

    <xsl:key name="LookupTableDetails" match="wd:Lookup_Table/wd:Advanced_Lookup_Table" use="wd:Advanced_Lookup_Table_Reference/wd:ID[@wd:type eq 'Advanced_Lookup_Table_ID']"/>

    <xsl:variable name="UsedCompensationPlans"
        select="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Compensation Plans Include Filter']/wd:Integration_Map_Value_Data/wd:Internal_Value_Data/wd:Instance_Reference/wd:ID[@wd:type eq 'Compensation_Plan_ID']"/>
    <xsl:variable name="LookupTableRefID" select="Results/wd:Lookup_Table/wd:Advanced_Lookup_Table/wd:Advanced_Lookup_Table_Reference/wd:ID[@wd:type eq 'Advanced_Lookup_Table_ID']"/>

    <xsl:key name="CompensationGradeChanges" match="Results/wd:Report_Data/wd:Report_Entry/wd:Compensation_Steps_group/wd:Current_Effective_Date" use="
            concat(
            ../../wd:Compensation_Grade_group/wd:Compensation_Grade/wd:ID[@wd:type eq 'Compensation_Grade_ID']
            , ../../wd:Compensation_Grade_Profile/wd:ID[@wd:type eq 'Compensation_Grade_Profile_ID']
            )
            "/>


    <xsl:template match="Results">
        <Updates>
            <xsl:apply-templates/>
        </Updates>
    </xsl:template>

    <xsl:template match="wd:Report_Entry[wd:Worker]">

        <xsl:variable name="ISOAlpha3" select="wd:DutyStation/wd:ISOAlpha3"/>
        <xsl:variable name="DSCode" select="wd:DutyStation/wd:Code"/>
        <xsl:variable name="DSName" select="wd:DutyStation/wd:Name"/>
        <xsl:variable name="EffectiveDate" select="wd:EffectiveDate => substring(0, 11)"/>

        <xsl:variable name="ISOAlpha3WithDSCode" select="
                if (key('ISOAlpha3WithDSCodeMapping', $ISOAlpha3)) then
                    key('ISOAlpha3WithDSCodeMapping', $ISOAlpha3)
                else
                    if ($ISOAlpha3WithDSCodeMappingDefaultValue) then
                        $ISOAlpha3WithDSCodeMappingDefaultValue
                    else
                        ''
                "/>

        <xsl:variable name="ISOAlpha3WithDSName" select="
                if (key('ISOAlpha3WithDSNameMapping', $ISOAlpha3)) then
                    key('ISOAlpha3WithDSNameMapping', $ISOAlpha3)
                else
                    if ($ISOAlpha3WithDSNameMappingDefaultValue) then
                        $ISOAlpha3WithDSNameMappingDefaultValue
                    else
                        ''
                "/>

        <xsl:variable name="ISOAlpha3WithDSName" select="
                if (key('ISOAlpha3WithDSNameMapping', $ISOAlpha3)) then
                    key('ISOAlpha3WithDSNameMapping', $ISOAlpha3)
                else
                    if ($ISOAlpha3WithDSNameMappingDefaultValue) then
                        $ISOAlpha3WithDSNameMappingDefaultValue
                    else
                        ''
                "/>


        <xsl:variable name="CompensationGradeID" select="wd:CompensationGrade/wd:ID[@wd:type = 'Compensation_Grade_ID']"/>
        <xsl:variable name="CompensationGradeProfileID" select="wd:CompensationGradeProfile/wd:ID[@wd:type = 'Compensation_Grade_Profile_ID']"/>

        <xsl:variable name="CompensationGradeProfileInclude" select="
                if (key('CompensationGradeProfileIncludeMapping', $CompensationGradeProfileID)) then
                    key('CompensationGradeProfileIncludeMapping', $CompensationGradeProfileID)
                else
                    if ($CompensationGradeProfileIncludeMappingDefaultValue) then
                        $CompensationGradeProfileIncludeMappingDefaultValue
                    else
                        ''
                "/>

        <xsl:variable name="CompensationGradeProfileExclude" select="
                if (key('CompensationGradeProfileExcludeMapping', $CompensationGradeProfileID)) then
                    key('CompensationGradeProfileExcludeMapping', $CompensationGradeProfileID)
                else
                    if ($CompensationGradeProfileExcludeMappingDefaultValue) then
                        $CompensationGradeProfileExcludeMappingDefaultValue
                    else
                        ''
                "/>

        <Worker>
            <Employee>
                <ID>{wd:Worker/wd:ID[@wd:type="Employee_ID"]}</ID>
                <Descriptor>{wd:Worker/@wd:Descriptor}</Descriptor>
            </Employee>
            <Position>
                <ID>{wd:Position/wd:ID[@wd:type="WID"]}</ID>
                <Descriptor>{wd:Position/@wd:Descriptor}</Descriptor>
            </Position>
            <Location>
                <ID>{wd:Location/wd:ID[@wd:type="Location_ID"]}</ID>
                <Descriptor>{wd:Location/@wd:Descriptor}</Descriptor>
            </Location>
            <CompensationGrade>
                <ID>{$CompensationGradeID}</ID>
                <Descriptor>{wd:CompensationGrade/@wd:Descriptor}</Descriptor>
            </CompensationGrade>
            <CompensationGradeProfile>
                <ID>{$CompensationGradeProfileID}</ID>
                <Descriptor>{wd:CompensationGradeProfile/@wd:Descriptor}</Descriptor>
            </CompensationGradeProfile>
            <EffectiveDate>{$EffectiveDate}</EffectiveDate>
            <ISOAlpha3>{$ISOAlpha3}</ISOAlpha3>
            <DSName>{$DSName}</DSName>
            <DSCode>{$DSCode}</DSCode>
            <CompensationGradeProfileInclude>{$CompensationGradeProfileInclude}</CompensationGradeProfileInclude>
            <CompensationGradeProfileExclude>{$CompensationGradeProfileExclude}</CompensationGradeProfileExclude>

            <ISOAlpha3WithDSCode>{$ISOAlpha3WithDSCode}</ISOAlpha3WithDSCode>
            <ISOAlpha3WithDSName>{$ISOAlpha3WithDSName}</ISOAlpha3WithDSName>

            <xsl:apply-templates>
                <xsl:with-param name="ISOAlpha3" select="$ISOAlpha3" tunnel="yes"/>
                <xsl:with-param name="DSCode" select="$DSCode" tunnel="yes"/>
                <xsl:with-param name="DSName" select="$DSName" tunnel="yes"/>
                <xsl:with-param name="EffectiveDate" select="$EffectiveDate" tunnel="yes"/>
                <xsl:with-param name="ISOAlpha3WithDSCode" select="$ISOAlpha3WithDSCode" tunnel="yes"/>
                <xsl:with-param name="ISOAlpha3WithDSName" select="$ISOAlpha3WithDSName" tunnel="yes"/>
                <xsl:with-param name="CompensationGradeID" select="$CompensationGradeID" tunnel="yes"/>
                <xsl:with-param name="CompensationGradeProfileID" select="$CompensationGradeProfileID" tunnel="yes"/>
                <xsl:with-param name="CompensationGradeProfileInclude" select="$CompensationGradeProfileInclude" tunnel="yes"/>
                <xsl:with-param name="CompensationGradeProfileExclude" select="$CompensationGradeProfileExclude" tunnel="yes"/>
            </xsl:apply-templates>
        </Worker>

    </xsl:template>
    <xsl:template match="wd:Compensation">
        <xsl:variable name="PlanID" select="wd:CompensationPlan/wd:ID[@wd:type eq 'Compensation_Plan_ID']"/>
        <xsl:variable name="CompensationPlanType" select="wd:Type/wd:ID[@wd:type = 'Compensation_Plan_Type_ID']"/>

        <xsl:if test="$PlanID = $UsedCompensationPlans">
            <xsl:choose>
                <xsl:when test="$CompensationPlanType eq 'CALCULATED'">
                    <xsl:apply-templates mode="CalculatedPlan" select="."/>
                </xsl:when>
                <xsl:when test="$CompensationPlanType eq 'BASEPAY'">
                    <xsl:apply-templates mode="BasepayPlan" select="."/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>Compensation Plan Type has been added that the integration does not support</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:if>
    </xsl:template>

    <xsl:template match="wd:Compensation" mode="BasepayPlan">
        <xsl:param name="ISOAlpha3" tunnel="yes"/>
        <xsl:param name="DSCode" tunnel="yes"/>
        <xsl:param name="DSName" tunnel="yes"/>
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="CompensationGradeID" tunnel="yes"/>
        <xsl:param name="CompensationGradeProfileID" tunnel="yes"/>

        <xsl:variable name="PlanID" select="wd:CompensationPlan/wd:ID[@wd:type eq 'Compensation_Plan_ID']"/>
        <xsl:variable name="CompensationGradeChangesList" select="key('CompensationGradeChanges', concat($CompensationGradeID, $CompensationGradeProfileID)) => distinct-values()"/>

        <Plan>
            <ID>{$PlanID}</ID>
            <Type>{wd:Type/wd:ID[@wd:type eq 'Compensation_Plan_Type_ID']}</Type>

            <CompensationGrade>
                <CompensationGradeID>{$CompensationGradeID}</CompensationGradeID>
                <CompensationGradeProfileID>{$CompensationGradeProfileID}</CompensationGradeProfileID>
                
                <xsl:for-each select="$CompensationGradeChangesList[. &gt; $EffectiveDate]">
                    <UpdateDate>{.}</UpdateDate>
                </xsl:for-each>
            </CompensationGrade>
        </Plan>

    </xsl:template>

    <xsl:template match="wd:Compensation" mode="CalculatedPlan">
        <xsl:param name="ISOAlpha3" tunnel="yes"/>
        <xsl:param name="DSCode" tunnel="yes"/>
        <xsl:param name="DSName" tunnel="yes"/>
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="ISOAlpha3WithDSCode" tunnel="yes"/>
        <xsl:param name="ISOAlpha3WithDSName" tunnel="yes"/>
        <xsl:param name="CompensationGradeProfileInclude" tunnel="yes"/>
        <xsl:param name="CompensationGradeProfileExclude" tunnel="yes"/>

        <xsl:variable name="PlanID" select="wd:CompensationPlan/wd:ID[@wd:type eq 'Compensation_Plan_ID']"/>

        <xsl:variable name="IncludeFilter" select="
                key('IncludeFilter', $PlanID)
                => replace('\[ISOAlpha3WithDSCode\]', $ISOAlpha3WithDSCode)
                => replace('\[ISOAlpha3WithDSName\]', $ISOAlpha3WithDSName)
                => replace('\[ISOAlpha3\]', $ISOAlpha3)
                => replace('\[DSCode\]', 'DS-' || $DSCode)
                => replace('\[DSName\]', $DSName)
                => replace('\[CompensationGradeProfile\]', $CompensationGradeProfileInclude)
                "/>
        <xsl:variable name="ExcluedeFilter" select="
                key('ExcluedeFilter', $PlanID)
                => replace('\[CompensationGradeProfile\]', $CompensationGradeProfileExclude)
                "/>

        <Plan>
            <ID>{$PlanID}</ID>
            <Type>{wd:Type/wd:ID[@wd:type eq 'Compensation_Plan_Type_ID']}</Type>
            <OriginalIncludeFilter>{key('IncludeFilter', $PlanID)}</OriginalIncludeFilter>

            <IncludeFilter>{$IncludeFilter}</IncludeFilter>
            <ExcluedeFilter>{$ExcluedeFilter}</ExcluedeFilter>

            <xsl:variable name="IncludeFilterTokenize" select="$IncludeFilter => normalize-space() => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>
            <xsl:variable name="ExcludeFilterTokenize" select="$ExcluedeFilter => normalize-space() => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>
            <xsl:variable name="Prefilter" select="''"/>

            <xsl:for-each select="
                    $LookupTableRefID => filter(function ($RefId) {
                        wd:AdvancedFilter($RefId, $IncludeFilterTokenize, $ExcludeFilterTokenize, $Prefilter)
                    })">
                <LookupTable>
                    <ID>{.}</ID>
                    <xsl:for-each select="key('LookupTableDetails', .)/wd:Advanced_Lookup_Table_Data/wd:Snapshot_Data[wd:Effective_Date &gt; $EffectiveDate]">
                        <UpdateDate>{wd:Effective_Date}</UpdateDate>
                    </xsl:for-each>
                </LookupTable>
            </xsl:for-each>
        </Plan>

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

</xsl:stylesheet>
