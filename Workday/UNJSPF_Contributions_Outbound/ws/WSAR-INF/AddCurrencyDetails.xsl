<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:ds1="urn:com.workday/bsvc"
    xmlns:hr="http://datacollection.unjspf.org/hr-common-orcl-1.0"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:r1="urn:com.workday.report/INT145_Pay_Calculation_Results_for_Worker"
    xmlns:c1="urn:com.workday.report/INT145_Currency_Rates"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:this="urn:this"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday.report/INT145_Pay_Calculation_Results_for_Worker"
    exclude-result-prefixes="xs this tv is ds1 env" version="3.0">

    <xsl:output indent="no"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory-copy" streamable="no" on-no-match="shallow-copy"/>

    <!-- ********************************************************************* -->
    <!-- This AddCurrencyDetails.xsl does the following:                       -->
    <!-- 1. Takes the currency code and swaps it out with the currency ID      -->
    <!-- 2. Rounds the base amount to 2 decimal precisions (USD) and creates   -->
    <!--    Exchange Rate to create a local currency amount rounded to its     -->
    <!--    decimal precision.                                                 -->
    <!-- 3. Swaps the duty station instance for the UNJSPF provided code       -->
    <!-- ********************************************************************* -->


    <xsl:template match="Agg">
        <!-- Loop through xmls -->
        <xsl:iterate select="*">
            <xsl:param name="RptOutput" as="element()?"/>
            <xsl:param name="DSMap" as="element()?"/>
            <xsl:param name="Currencies" as="element()?"/>

            <!--
                <xsl:param name="AllDutyStations" as="element()?"/>-->

            <xsl:choose>

                <!-- Processing duty station maps -->
                <xsl:when test="self::ds1:Maps">
                    <xsl:next-iteration>
                        <xsl:with-param name="DSMap">
                            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
                        </xsl:with-param>
                    </xsl:next-iteration>
                </xsl:when>

                <!-- Processing Currencies -->
                <xsl:when test="self::c1:Report_Data">
                    <xsl:next-iteration>
                        <xsl:with-param name="Currencies">
                            <c1:Currencies>
                                <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
                            </c1:Currencies>
                        </xsl:with-param>
                    </xsl:next-iteration>
                </xsl:when>

                <!-- Processing get worker response putting dependents into variable-->
                <xsl:when test="self::r1:Rpt">
                    <r1:Rpt>
                        <xsl:apply-templates select="*/copy-of()" mode="in-memory">
                            <xsl:with-param name="DSMap" select="$DSMap"/>
                            <xsl:with-param name="Currencies" select="$Currencies"/>
                        </xsl:apply-templates>
                    </r1:Rpt>
                </xsl:when>

            </xsl:choose>

        </xsl:iterate>
    </xsl:template>

    <!-- Duty Stations -->
    <xsl:template
        match="ds1:Integration_Map_Data[ds1:Integration_Map_Name = 'UN Duty Station Code']"
        mode="in-memory">
        <ds1:DSData>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
        </ds1:DSData>
    </xsl:template>

    <!-- Map Details -->
    <xsl:template match="ds1:Integration_Map_Value_Data" mode="in-memory">
        <ds1:DutyStation>
            <ds1:WID>
                <xsl:value-of
                    select="ds1:Internal_Value_Data/ds1:Instance_Reference/ds1:ID[@ds1:type = 'WID']"
                />
            </ds1:WID>
            <ds1:Code>
                <xsl:value-of select="ds1:External_Value_Data/ds1:Text"/>
            </ds1:Code>
        </ds1:DutyStation>
    </xsl:template>

    <!-- Currencies -->
    <xsl:template match="c1:Report_Entry" mode="in-memory">
        <c1:Currency>
            <c1:Code>
                <xsl:value-of
                    select="c1:Source_Currency_group/c1:Currency/c1:ID[@c1:type = 'Currency_Numeric_Code']"
                />
            </c1:Code>
            <c1:ID>
                <xsl:value-of
                    select="c1:Source_Currency_group/c1:Currency/c1:ID[@c1:type = 'Currency_ID']"/>
            </c1:ID>
            <c1:Prec>
                <xsl:value-of select="c1:Source_Currency_group/c1:precision"/>
            </c1:Prec>
        </c1:Currency>
    </xsl:template>

    <!-- Saving Response Data in variable RptOutput  -->
    <xsl:template match="r1:Report_Entry" mode="in-memory">
        <xsl:param name="DSMap"/>
        <xsl:param name="Currencies"/>

        <!--<xsl:copy-of select="$Currencies"/>-->

        <r1:RptEntry>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy">
                <xsl:with-param name="DSMap" select="$DSMap"/>
                <xsl:with-param name="Currencies" select="$Currencies"/>
            </xsl:apply-templates>
        </r1:RptEntry>
    </xsl:template>

    <!-- Swap out the duty stations, currency codes and create amount in local currency -->
    <xsl:template match="r1:pay_Result_Line | r1:retro_Result_Line" mode="in-memory-copy">
        <xsl:param name="DSMap"/>
        <xsl:param name="Currencies"/>
        <xsl:param name="PayCurrencyCode" select="r1:pay_Currency_Code | r1:ret_Currency_Code"/>
        <xsl:param name="CurCodeID"
            select="$Currencies/c1:Currencies/c1:Currency[c1:Code = $PayCurrencyCode][1]/c1:ID"/>
        <xsl:param name="Precision"
            select="$Currencies/c1:Currencies/c1:Currency[c1:Code = $PayCurrencyCode][1]/c1:Prec"/>
        <xsl:param name="ExRate" select="r1:pay_exchangeRate | r1:ret_exchangeRate"/>

        <xsl:element name="wd:{local-name()}">
            <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy">
                <xsl:with-param name="CurCodeID" select="$CurCodeID"/>
                <xsl:with-param name="Precision" select="$Precision"/>
                <xsl:with-param name="ExRate" select="$ExRate"/>
                <xsl:with-param name="DSMap" select="$DSMap"/>
            </xsl:apply-templates>
        </xsl:element>

    </xsl:template>

    <!-- Replace Currency Codes -->
    <xsl:template match="r1:pay_Currency_Code | r1:ret_Currency_Code" mode="in-memory-copy">
        <xsl:param name="CurCodeID"/>
        <xsl:param name="Precision"/>
        <xsl:param name="PayCurrencyCode" select="."/>

        <xsl:element name="wd:{local-name()}">
            <xsl:value-of select="$CurCodeID"/>
        </xsl:element>

        <wd:Precision>
            <xsl:value-of select="$Precision"/>
        </wd:Precision>

    </xsl:template>

    <!-- Add local currencies -->
    <xsl:template match="r1:pay_baseAmount | r1:ret_APR_Current | r1:ret_APR_Orig"
        mode="in-memory-copy">
        <xsl:param name="Precision"/>
        <xsl:param name="ExRate"/>
        <xsl:param name="BaseAmount" select="format-number(xs:decimal(.), '0.00')"/>

        <!-- Creates a string for format number function -->
        <xsl:param name="LocalAmount">
            <xsl:choose>
                <xsl:when test="xs:integer($Precision) = 0">
                    <xsl:value-of
                        select="format-number(xs:decimal($BaseAmount) * xs:decimal($ExRate), '0')"/>
                </xsl:when>
                <xsl:when test="xs:integer($Precision) = 1">
                    <xsl:value-of
                        select="format-number(xs:decimal($BaseAmount) * xs:decimal($ExRate), '0.0')"
                    />
                </xsl:when>
                <xsl:when test="xs:integer($Precision) = 2">
                    <xsl:value-of
                        select="format-number(xs:decimal($BaseAmount) * xs:decimal($ExRate), '0.00')"
                    />
                </xsl:when>
                <xsl:when test="xs:integer($Precision) = 3">
                    <xsl:value-of
                        select="format-number(xs:decimal($BaseAmount) * xs:decimal($ExRate), '0.000')"
                    />
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>Error</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:param>

        <wd:prRate>
            <!-- Copy existing element and rounded value -->
            <wd:baseAmount>
                <xsl:value-of select="$BaseAmount"/>
            </wd:baseAmount>

            <!-- Create the local currency amount -->
            <wd:localAmount>
                <xsl:value-of select="$LocalAmount"/>
            </wd:localAmount>
        </wd:prRate>

    </xsl:template>

    <!-- Update duty stations from integration map -->
    <xsl:template match="r1:pay_dutyStationCode | r1:ret_dutyStationCode" mode="in-memory-copy">
        <xsl:param name="DSMap"/>
        <xsl:param name="DutyStationWID" select="r1:ID[@r1:type = 'WID']"/>
        <xsl:param name="UNJSPFDSCode"
            select="$DSMap/ds1:DSData/ds1:DutyStation[ds1:WID = $DutyStationWID]/ds1:Code"/>

        <wd:dutyStationCode>
            <!--<xsl:copy-of select="$DSMap"/>-->
            <xsl:value-of select="$UNJSPFDSCode"/>
        </wd:dutyStationCode>
    </xsl:template>

</xsl:stylesheet>
