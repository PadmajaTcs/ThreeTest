<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tdf="urn:com.workday/tdf"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" expand-text="yes" version="3.0">

    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="compensationUpdate" streamable="no" on-no-match="shallow-copy"/>

    <xsl:output indent="yes"/>

    <xsl:param name="postAdjustmentPlansList"/>
    <xsl:param name="testPostAdjustmentPlansList"/>

    <xsl:template match="Results">
        <Requests>
            <xsl:apply-templates select="env:Envelope/env:Body/wd:Get_Compensation_Plans_Response/wd:Response_Data/wd:Compensation_Plan">
                <xsl:with-param name="AllowancesToChange" select="Allowances/Allowance" tunnel="yes"/>
            </xsl:apply-templates>
        </Requests>

    </xsl:template>

    <xsl:template match="wd:Compensation_Plan">
        <Request>
            <PlanName>
                <xsl:value-of select="wd:Compensation_Plan_Reference/wd:ID"/>
            </PlanName>
            <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
                <env:Body>
                    <wd:Put_Compensation_Plan_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v41.0">
                        <xsl:apply-templates mode="compensationUpdate"/>
                    </wd:Put_Compensation_Plan_Request>
                </env:Body>
            </env:Envelope>
        </Request>
    </xsl:template>

    <xsl:template match="wd:Allowance_Plan_Percent_Based_Profile_Replacement_Data_Details/wd:Percent/text()" mode="compensationUpdate">
        <xsl:param name="AllowancesToChange" tunnel="yes"/>

        <xsl:variable name="OriginalPercent" select="."/>

        <xsl:variable name="AllowancePlan" select="ancestor::wd:Compensation_Plan_Data/wd:Compensation_Plan_ID"/>

        <xsl:variable name="ConditionRule"
            select="ancestor::wd:Allowance_Plan_Percent_Based_Profile_Replacement_Data/wd:Eligibility_Rule_Reference/wd:ID[@wd:type eq 'Condition_Rule_ID']"/>
        <xsl:variable name="ConditionRuleTokenize" select="$ConditionRule => lower-case() => tokenize('_') => distinct-values() => sort()"/>

        <xsl:variable name="ChangedValue">
            <xsl:for-each select="$AllowancesToChange">

                <xsl:variable name="AllowanceToChange" select="."/>
                <xsl:variable name="AllowanceFilter" select="$AllowanceToChange/Filter"/>
                <xsl:variable name="AllowanceFilterTokenize" select="$AllowanceFilter => lower-case() => tokenize('\s+') => distinct-values() => sort()"/>

                <xsl:variable name="isCompensationUpdate" select="
                        filter($ConditionRuleTokenize, function ($i) {
                            $i = $AllowanceFilterTokenize
                        }) => deep-equal($AllowanceFilterTokenize)
                        "/>

                <xsl:choose>
                    <xsl:when test="$isCompensationUpdate and $AllowancePlan = tokenize($postAdjustmentPlansList, ',')">{format-number(($AllowanceToChange/PostAdjustment) div 100,
                        '0.###')}</xsl:when>

                    <xsl:when test="false() and $isCompensationUpdate and $AllowancePlan = tokenize($testPostAdjustmentPlansList, ',')">{format-number($OriginalPercent + 0.01,
                        '0.###')}</xsl:when>

                    <xsl:when test="true() and $isCompensationUpdate and $AllowancePlan = tokenize($testPostAdjustmentPlansList, ',')">{format-number(($AllowanceToChange/PostAdjustment) div 100,
                        '0.###')}</xsl:when>
                </xsl:choose>
            </xsl:for-each>
        </xsl:variable>

        <xsl:text>{if ($ChangedValue != '') then $ChangedValue else $OriginalPercent}</xsl:text>


    </xsl:template>

</xsl:stylesheet>
