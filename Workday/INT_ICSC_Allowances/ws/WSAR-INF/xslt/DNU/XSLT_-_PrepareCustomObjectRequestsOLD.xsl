<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs"
    version="3.0" expand-text="yes">

    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>

    <xsl:key name="ExceptionMap" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Duty Station Exceptions Mapping']/wd:Integration_Map_Value_Data"
        use="tokenize(wd:Internal_Value_Data/wd:Text, ' ')"/>

    <xsl:key name="PostAdjustmentTransitionalAllowanceMap"
        match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Post Adjustment Transitional']/wd:Integration_Map_Value_Data"
        use="wd:Internal_Value_Data/wd:Text"/>

    <xsl:key name="AllowanceUsed" match="Results/wd:Maps/wd:Integration_Map_Data[wd:Integration_Map_Name eq 'Allowance Used']/wd:Integration_Map_Value_Data"
        use="wd:External_Value_Data/wd:Text"/>

    <xsl:key name="DutyStationAttributesMap" match="Results/wd:Report_Data/wd:Report_Entry[wd:Duty_Station]" use="wd:Code"/>

    <xsl:variable name="LookupTableRefID" select="Results/wd:Report_Data/wd:Report_Entry/wd:Lookup/wd:ID[@wd:type eq 'Advanced_Lookup_Table_ID']"/>

    <xsl:template match="Results">
        <Requests>
            <xsl:apply-templates/>
        </Requests>
    </xsl:template>

    <xsl:template match="Results/Allowances/Allowance">

        <CustomObject>
            <xsl:variable name="DutyStation" select="DutyStation"/>
            <xsl:variable name="Alpha3" select="Alpha3"/>
            
            <xsl:variable name="StartDate" select="PTA_EffectiveDate"/>
            <xsl:variable name="Percentage" select="if (PTA_Allow != '') then PTA_Allow else '0'"/>
            <xsl:variable name="EligibilityDate"  select="
                if ($Percentage eq '0') then
                EffectiveDate
                else
                PTA_EntitleDate
                "/>
            
            <xsl:variable name="DutyStationAttributesID" select="key('DutyStationAttributesMap', $Alpha3)/wd:ReferenceID"/>
            <xsl:variable name="CustomOrganizationReferenceString" select="'Custom_Organization_Reference_ID=' || $DutyStationAttributesID"/>

            <xsl:variable name="DutyStationAttributesCustomObjects" select="key('DutyStationAttributesMap', $Alpha3)/wd:Post_Adjustment_Transitional_Allowance_Details_group"/>
            <xsl:variable name="DutyStationAttributesCustomObjectsOpen"
                select="key('DutyStationAttributesMap', $Alpha3)/wd:Post_Adjustment_Transitional_Allowance_Details_group[empty(wd:PTA_EndDate)]"/>

            <DubugData>
                <DutyStation>{$DutyStation}</DutyStation>
                <Alpha3>{$Alpha3}</Alpha3>
                <DutyStationAttributesID>{$DutyStationAttributesID}</DutyStationAttributesID>
                <CFNumber>{count($DutyStationAttributesCustomObjects)}</CFNumber>
                <CFNumberOfOpen>{count($DutyStationAttributesCustomObjectsOpen)}</CFNumberOfOpen>
                <CFList>
                    <xsl:copy-of select="$DutyStationAttributesCustomObjectsOpen"/>
                </CFList>
            </DubugData>
            
            <xsl:for-each select="$DutyStationAttributesCustomObjectsOpen">
                
                <xsl:variable name="CustomObjectStartDate" select="wd:PTA_StartDate => substring(0, 11)"/>
                
                <!-- Do not allow to row with the same Start Date twice -->
                <xsl:if test="$CustomObjectStartDate != $StartDate or $Percentage = '0'">
                    <xsl:call-template name="Request">
                        <xsl:with-param name="StartDate" select="wd:PTA_StartDate"/>
                        <xsl:with-param name="EndDate" select="$EligibilityDate => wd:LastDayOfPreviousMonth()"/>
                        <xsl:with-param name="EligibilityDate" select="wd:PTA_EligibilityDate"/>
                        <xsl:with-param name="Percentage" select="wd:PTA_Percentage"/>
                        <xsl:with-param name="ReferenceString" select="$CustomOrganizationReferenceString"/>
                    </xsl:call-template>
                </xsl:if>
            </xsl:for-each>

            <xsl:if test="$Percentage != '0'">
                <xsl:call-template name="Request">
                    <xsl:with-param name="StartDate" select="$StartDate"/>
                    <xsl:with-param name="EligibilityDate" select="$EligibilityDate"/>
                    <xsl:with-param name="Percentage" select="$Percentage"/>
                    <xsl:with-param name="ReferenceString" select="$CustomOrganizationReferenceString"/>
                </xsl:call-template>
            </xsl:if>
        </CustomObject>
    </xsl:template>

    <xsl:template name="Request">
        <xsl:param name="StartDate"/>
        <xsl:param name="EligibilityDate"/>
        <xsl:param name="Percentage"/>
        <xsl:param name="EndDate"/>
        <xsl:param name="ReferenceString"/>

        <Request>
            <ptastartDate>{$StartDate}</ptastartDate>
            <ptaEligibilityDate>{$EligibilityDate}</ptaEligibilityDate>
            <ptaPercentage>{$Percentage}</ptaPercentage>
            <ptaendDate>{$EndDate}</ptaendDate>
            <customOrganization>
                <id>{$ReferenceString}</id>
            </customOrganization>
        </Request>

    </xsl:template>

    <xsl:function name="wd:LastDayOfPreviousMonth">
        <xsl:param name="Date"/>
        <xsl:variable name="Tokens" select="$Date => tokenize('-')"/>

        <xsl:text>{xs:date($Tokens[1] || '-' || $Tokens[2] || '-01') - xs:dayTimeDuration('P1D')}</xsl:text>
    </xsl:function>

</xsl:stylesheet>
