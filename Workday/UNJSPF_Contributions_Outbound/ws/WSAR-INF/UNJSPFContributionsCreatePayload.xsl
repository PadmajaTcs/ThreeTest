<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:fin="http://datacollection.unjspf.org/financial-1.0"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:r1="urn:com.workday.report/INT145_Pay_Calculation_Results_for_Worker"
    xmlns:x1="urn:com.workday.report/INT145_Currency_Rates"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:ds1="urn:com.workday/bsvc"
    xmlns:wd="urn:com.workday/bsvc" xmlns:this="urn:this"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:pr1="urn:com.WorkerPeriods"
    xmlns:meta="metadata" exclude-result-prefixes="xs this tv is env r1 x1" version="3.0">

    <xsl:output indent="yes"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory-copy" streamable="no" on-no-match="shallow-copy"/>

    <xsl:param name="p.EntMoment"/>
    <xsl:param name="FormattedEntDatetime" as="xs:dateTime"
        select="xs:dateTime(format-dateTime($p.EntMoment, '[Y0001]-[M01]-[D01]T[H01]:[m01]:[s01]'))"/>
    <xsl:param name="p.BatchID"/>
    <xsl:param name="ia.LeaveTypes"/>
    <xsl:param name="p.Company"/>
    <xsl:param name="ia.AprPC"/>
    <xsl:param name="ia.LangPC"/>
    <xsl:param name="ia.NonResPC"/>

    <!-- ********************************************************************** -->
    <!-- UNJSPFContributionsCreatePayload.xsl                                   -->
    <!-- Expected payload: Aggregated XML with payroll lines and summary lines  -->
    <!--    based on worker and period/subperiod                                -->
    <!-- Expected behavior:                                                     -->
    <!-- 1. Puts payroll lines and retro lines in memory and outputs them       -->
    <!--    by subperiods while formatting for expected format from UNJSPF      -->
    <!-- 2. Aggregates Non-resident and language allowances into APR, EE and ER -->
    <!--    contributions                                                       -->
    <!-- 3. Calculates the local amounts for all base amount values based on    -->
    <!--    conversion and applies decimal precision                            -->
    <!-- 4. Assigns currency code to the numeric value for currency.            -->
    <!-- 5. Applies duty station map to the duty station codes.                 -->
    <!-- ********************************************************************** -->

    <xsl:template match="Agg">
        <Agg>
            <!-- Loop through xmls -->
            <xsl:iterate select="*">
                <xsl:param name="PayLines" as="element()?"/>
                <xsl:param name="DutyStations" as="element()?"/>
                <xsl:param name="XRates" as="element()?"/>

                <xsl:choose>

                    <!-- Storing Duty Stations into memory -->
                    <xsl:when test="self::ds1:Maps">
                        <xsl:next-iteration>
                            <xsl:with-param name="DutyStations">
                                <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>

                    <!-- Storing currency codes and precision into memory -->
                    <xsl:when test="self::x1:Report_Data">
                        <xsl:next-iteration>
                            <xsl:with-param name="XRates">
                                <wd:XRates>
                                    <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
                                </wd:XRates>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>

                    <!-- Processing Payroll and retro lines and putting into memory -->
                    <!-- Note: not using currency data because some of the lines do not have the currencies or xrates -->
                    <xsl:when test="self::r1:Rpt">
                        <xsl:next-iteration>
                            <xsl:with-param name="PayLines">
                                <xsl:apply-templates select="*/copy-of()" mode="in-memory">
                                    <xsl:with-param name="DutyStations" select="$DutyStations"/>
                                </xsl:apply-templates>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>

                    <!-- Group by dates and format and apply currency rates data -->
                    <xsl:when test="self::pr1:RptData">
                        <pr1:RptData>
                            <xsl:apply-templates select="*/copy-of()" mode="in-memory">
                                <xsl:with-param name="PayLines" select="$PayLines"/>
                                <xsl:with-param name="XRates" select="$XRates"/>
                            </xsl:apply-templates>
                        </pr1:RptData>
                    </xsl:when>

                </xsl:choose>

            </xsl:iterate>
        </Agg>
    </xsl:template>


    <!-- ********** Duty Stations in Memory ********** -->
    <!-- Integration Maps -->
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

    <!-- ********** Currencies and Precisions in Memory ********** -->
    <!-- Exchange Rates -->
    <xsl:template match="x1:Report_Entry" mode="in-memory">
        <x1:XRate>
            <x1:Code>
                <xsl:value-of
                    select="x1:Source_Currency_group/x1:Currency/x1:ID[@x1:type = 'Currency_Numeric_Code']"
                />
            </x1:Code>
            <x1:CurID>
                <xsl:value-of
                    select="x1:Source_Currency_group/x1:Currency/x1:ID[@x1:type = 'Currency_ID']"/>
            </x1:CurID>
            <x1:Prec>
                <xsl:value-of select="x1:Source_Currency_group/x1:precision"/>
            </x1:Prec>
        </x1:XRate>
    </xsl:template>

    <!-- PayLines -->
    <xsl:template match="r1:Report_Entry" mode="in-memory">
        <xsl:param name="DutyStations"/>

        <r1:RptEntry>
            <xsl:apply-templates
                select="r1:staffMemberHeader/copy-of() | r1:pay_Result_Line/copy-of() | r1:retro_Result_Line/copy-of()"
                mode="in-memory">
                <xsl:with-param name="DutyStations" select="$DutyStations"/>
            </xsl:apply-templates>
        </r1:RptEntry>
    </xsl:template>

    <!-- staff member header -->
    <xsl:template match="r1:staffMemberHeader" mode="in-memory">
        <r1:staffMemberHeader>
            <r1:orgStaffID>
                <xsl:value-of select="r1:orgStaffID"/>
            </r1:orgStaffID>
        </r1:staffMemberHeader>
    </xsl:template>

    <!-- All Payroll lines that do not have a Retro -->
    <xsl:template match="r1:pay_Result_Line | r1:retro_Result_Line" mode="in-memory">
        <xsl:param name="DutyStations"/>
        <xsl:param name="payWID" select="r1:Instance/r1:ID[@r1:type = 'WID']"/>

        <xsl:param name="smContributionEE" select="r1:APR_EE"/>
        <xsl:param name="smContributionER" select="r1:APR_ER"/>

        <xsl:element name="fin:{this:getElementName(local-name())}">
            <xsl:attribute name="fin:transactionID">
                <xsl:value-of select="$payWID"/>
            </xsl:attribute>

            <xsl:apply-templates select="r1:ret_RetroTarget/copy-of()" mode="in-memory"/>
            <!--<RetTest>
                <xsl:copy-of select="r1:ret_RetroTarget/copy-of()"/>
            </RetTest>-->
            <!--<xsl:copy-of select="r1:PayResultLine"/>-->

            <xsl:apply-templates select="
                    r1:effectiveStartDate/copy-of() |
                    r1:effectiveEndDate/copy-of() |
                    r1:ret_IsSubPeriod/copy-of()" mode="in-memory"/>

            <xsl:choose>
                <xsl:when test="r1:pay_LeaveType">
                    <xsl:apply-templates select="./copy-of()" mode="in-memory"/>
                </xsl:when>
                <xsl:otherwise>
                    <fin:lwopContribFlag>false</fin:lwopContribFlag>
                </xsl:otherwise>
            </xsl:choose>

            <fin:salaryInfo>
                <xsl:apply-templates select="
                        r1:category/copy-of() |
                        r1:grade/copy-of() |
                        r1:step/copy-of()" mode="in-memory-copy"/>
            </fin:salaryInfo>

            <xsl:apply-templates select="r1:dutyStationCode" mode="in-memory">
                <xsl:with-param name="DutyStations" select="$DutyStations"/>
            </xsl:apply-templates>

            <xsl:apply-templates select="
                    r1:partTimePct/copy-of() |
                    r1:Currency_Code/copy-of() |
                    r1:exchangeRate/copy-of()" mode="in-memory-copy"/>

            <!--<xsl:apply-templates select="r1:prRate" mode="in-memory"/>-->

            <xsl:apply-templates select="
                    r1:APR_EE/copy-of() |
                    r1:APR_ER/copy-of() |
                    r1:Lang_EE/copy-of() |
                    r1:Lang_ER/copy-of() |
                    r1:NRes_EE/copy-of() |
                    r1:NRes_ER/copy-of() |
                    r1:baseAmount/copy-of() |
                    r1:APR_Orig/copy-of() |
                    r1:APR_EE_Orig/copy-of() |
                    r1:APR_ER_Orig/copy-of() |
                    r1:Lang_EE_Orig/copy-of() |
                    r1:Lang_ER_Orig/copy-of() |
                    r1:NRes_EE_Orig/copy-of() |
                    r1:NRes_ER_Orig/copy-of() |
                    r1:APR_Annual_Current/copy-of() |
                    r1:APR_Annual_Orig/copy-of() |
                    r1:Lang_Annual_Orig/copy-of() |
                    r1:NRes_Annual_Orig/copy-of() |
                    r1:APR_EE_Current/copy-of() |
                    r1:APR_ER_Current/copy-of()" mode="in-memory"/>

            <!--<fin:smTransaction>
                <fin:smContribution>
                    <fin:localAmountSM>
                        <xsl:value-of select="$smContributionEE"/>
                    </fin:localAmountSM>
                    <fin:baseAmountSM>
                        <xsl:value-of select="$smContributionEE"/>
                    </fin:baseAmountSM>
                    <fin:LocalAmountOrg>
                        <xsl:value-of select="$smContributionER"/>
                    </fin:LocalAmountOrg>
                    <fin:baseAmountOrg>
                        <xsl:value-of select="$smContributionER"/>
                    </fin:baseAmountOrg>
                </fin:smContribution>
            </fin:smTransaction>-->

        </xsl:element>

    </xsl:template>

    <!-- Assigning namespaces for future ease of use -->
    <xsl:template match="
            r1:APR_EE |
            r1:APR_ER |
            r1:Lang_EE |
            r1:Lang_ER |
            r1:NRes_EE |
            r1:NRes_ER |
            r1:baseAmount |
            r1:ret_IsSubPeriod |
            r1:APR_Orig |
            r1:APR_EE_Orig |
            r1:APR_ER_Orig |
            r1:Lang_EE_Orig |
            r1:Lang_ER_Orig |
            r1:NRes_EE_Orig |
            r1:NRes_ER_Orig |
            r1:APR_Annual_Current |
            r1:APR_Annual_Orig |
            r1:Lang_Annual_Orig |
            r1:NRes_Annual_Orig |
            r1:APR_EE_Current |
            r1:APR_EE_Orig |
            r1:APR_ER_Current |
            r1:APR_ER_Orig
            " mode="in-memory">
        <xsl:element name="fin:{local-name()}">
            <xsl:value-of select="."/>
        </xsl:element>
    </xsl:template>

    <!-- Update duty stations from integration map -->
    <xsl:template match="r1:dutyStationCode" mode="in-memory">
        <xsl:param name="DutyStations"/>

        <xsl:param name="DutyStationRptWID" select="r1:ID[@r1:type = 'WID']"/>

        <xsl:param name="UNJSPFDSCode"
            select="$DutyStations/ds1:DSData/ds1:DutyStation[ds1:WID = $DutyStationRptWID]/ds1:Code"/>

        <fin:dutyStationCode>
            <xsl:value-of select="$UNJSPFDSCode"/>
        </fin:dutyStationCode>
    </xsl:template>

    <!-- Retro Target -->
    <xsl:template match="r1:ret_RetroTarget" mode="in-memory">
        <fin:retTarget>
            <xsl:value-of select="r1:ID[@r1:type = 'WID']"/>
        </fin:retTarget>
    </xsl:template>

    <!-- Remove unnecessary fields -->
    <xsl:template
        match="r1:Worker | r1:PayResultLine | r1:CF_ESI_related_calc_APR_Base_Unprorated | r1:Instance | r1:CF_ESI_Related_Calc_Currency_Code | r1:CF_ESI_related_calc_UNJSPF_EE_Contribution"
        mode="in-memory-copy"/>

    <!-- Processing worker's periods  -->
    <xsl:template match="pr1:Worker" mode="in-memory">
        <xsl:param name="PayLines"/>
        <xsl:param name="XRates"/>
        <xsl:param name="OrgStaffID" select="pr1:orgStaffID"/>

        <xsl:param name="WorkerPaylines"
            select="$PayLines/r1:RptEntry[r1:staffMemberHeader/r1:orgStaffID = $OrgStaffID]"/>

        <fin:transactionList>
            <!--<xsl:copy-of select="$WorkerPaylines"/>-->
            <fin:staffMemberHeader>
                <fin:orgStaffID>
                    <xsl:value-of select="$OrgStaffID"/>
                </fin:orgStaffID>
                <fin:pensionNumber>
                    <xsl:value-of select="pr1:pensionNumber"/>
                </fin:pensionNumber>
                <fin:firstName>
                    <xsl:value-of select="pr1:firstName"/>
                </fin:firstName>
                <fin:lastName>
                    <xsl:value-of select="pr1:lastName"/>
                </fin:lastName>
                <fin:birthDate>
                    <xsl:value-of select="pr1:birthDate"/>
                </fin:birthDate>
            </fin:staffMemberHeader>
            
            <xsl:apply-templates select="pr1:Pay/copy-of()" mode="in-memory">
                <xsl:with-param name="WorkerPaylines" select="$WorkerPaylines"/>
                <xsl:with-param name="XRates" select="$XRates"/>
            </xsl:apply-templates>

        </fin:transactionList>
    </xsl:template>

    <!-- Need to aggregate certain pay lines to include Lang, Non-Res into APR -->
    <!-- Lines out of Workday are based on the pay component.  These particular calculations need to be grouped into the original APR line. This is done by date -->

    <xsl:template match="pr1:Pay" mode="in-memory">
        <xsl:param name="WorkerPaylines"/>
        <xsl:param name="XRates"/>
        <xsl:param name="PayStart" select="pr1:payStart"/>
        <xsl:param name="PayEnd" select="pr1:payEnd"/>
        <xsl:param name="Category" select="pr1:category"/>
        <xsl:param name="Grade" select="pr1:grade"/>
        <xsl:param name="Step" select="pr1:step"/>
        <xsl:param name="pay_FTE" select="pr1:partTimePct"/>

        <!-- Retro Line Dates are already formatted -->
        <xsl:variable name="RetLineByDate" select="$WorkerPaylines/fin:retro_Result_Line[fin:effectiveStartDate = format-date($PayStart, '[Y0001]-[M01]-[D01]') and fin:effectiveEndDate = format-date($PayEnd, '[Y0001]-[M01]-[D01]')]"/>

        <xsl:variable name="PayLinesByDate" select="$WorkerPaylines/fin:transaction[fin:effectiveStartDate = $PayStart and fin:effectiveEndDate = $PayEnd and fin:baseAmount &gt; 0]"/>

        <xsl:variable name="MaxApr" select="max($PayLinesByDate/fin:baseAmount)"/>

        <xsl:variable name="MaxPayLine" select="$PayLinesByDate[fin:baseAmount = $MaxApr]"/>

        <xsl:variable name="AdjPayLinesByDate" select="$WorkerPaylines/fin:transaction[fin:effectiveStartDate = $PayStart and fin:effectiveEndDate = $PayEnd and fin:baseAmount &lt; 0]"/>

        <!-- This needs to be outside the for-loop because some adjustments don't have the currency code because it was not a value that changed. -->
        <xsl:variable name="CurCode" select="$PayLinesByDate[1]/fin:currencyCode"/>

        <!-- Max condition there to choose the larger of Frozen and Non-Frozen APRs -->
        <xsl:for-each select="$MaxPayLine">
            
            <!-- Must do this because of the nature of the payroll lines -->
            <xsl:variable name="TransID" select="$MaxPayLine/@fin:transactionID"/>
            <xsl:variable name="RetroSource" select="$RetLineByDate[fin:retTarget = $TransID]"/>

            <xsl:variable name="LangEE"
                select="xs:decimal(this:GetOneValueOrOtherValue('Lang_EE', 'Lang_EE_Orig', $MaxPayLine, $RetroSource))"/>
            <!--<xsl:variable name="LangEE" select="1"/>-->

            <xsl:variable name="LangER"
                select="xs:decimal(this:GetOneValueOrOtherValue('Lang_ER', 'Lang_ER_Orig', $MaxPayLine, $RetroSource))"/>
            <!--<xsl:variable name="LangER" select="1"/>-->

            <xsl:variable name="NResER"
                select="xs:decimal(this:GetOneValueOrOtherValue('NRes_EE', 'NRes_EE_Orig', $MaxPayLine, $RetroSource))"/>
            <!--<xsl:variable name="NResER" select="1"/>-->
 
            <xsl:variable name="NResEE"
                select="xs:decimal(this:GetOneValueOrOtherValue('NRes_ER', 'NRes_ER_Orig', $MaxPayLine, $RetroSource))"/>
            <!--<xsl:variable name="NResEE" select="1"/>-->
            
            <xsl:variable name="AprEE"
                select="xs:decimal(this:GetOneValueOrOtherValue('APR_EE', 'APR_EE_Orig', $MaxPayLine, $RetroSource))"/>
            <!--<xsl:variable name="AprEE" select="1"/>-->
            
            <xsl:variable name="AprER"
                select="xs:decimal(this:GetOneValueOrOtherValue('APR_ER', 'APR_ER_Orig', $MaxPayLine, $RetroSource))"/>
            <!--<xsl:variable name="AprER" select="1"/>-->
            
            <!-- Need to calculate this whether this is given or not. This is used just below for Monthly Allowance -->
            <xsl:variable name="AnnualLangAllowance"
                select="xs:decimal(this:GetOneValueOrOtherValue('APR_Annual_Current', 'APR_Annual_Orig', $MaxPayLine, $RetroSource))"/> 
            
            <!-- USD is not in the list of currencies because it is an exchange rate table. There is no stand alone currency RDS -->
            <xsl:variable name="Precision">
                <xsl:choose>
                    <xsl:when test="$CurCode = '840'">
                        <xsl:value-of select="xs:decimal(2)"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of
                            select="$XRates/wd:XRates/x1:XRate[x1:Code = $CurCode][1]/x1:Prec"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>
            
            <xsl:variable name="FTE">
                <!--<xsl:value-of select="1"/>-->
                <xsl:choose>
                    <xsl:when test="$pay_FTE != ''">
                        <xsl:value-of select="$pay_FTE"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$RetroSource/fin:partTimePct"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>
            
            <xsl:variable name="XRate">
                <xsl:choose>
                    <xsl:when test="$MaxPayLine/fin:exchangeRate">
                        <xsl:value-of select="max(xs:decimal($MaxPayLine/fin:exchangeRate))"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$RetroSource/fin:exchangeRate"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>
            
            <xsl:variable name="Error">
                <xsl:choose>
                    <xsl:when test="not($Precision)">
                        <xsl:text>Currency code not determined</xsl:text>
                    </xsl:when>
                    <xsl:when test="not($MaxApr)">
                        <xsl:text>APR not assigned</xsl:text>
                    </xsl:when>
                    <xsl:when test="not($XRate)">
                        <xsl:text>Exchange Rate not present</xsl:text>
                    </xsl:when>
                    <xsl:when test="not($FTE)">
                        <xsl:text>FTE not present</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:text>None</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>
            
            <!-- Annual rate divided by 12 -->
            <xsl:variable name="MonthlyLangAllowance">
                <xsl:choose>
                    <xsl:when test="$AnnualLangAllowance">
                        <xsl:sequence>
                            <xsl:value-of select="this:ConvertWithDecimals($Precision, xs:decimal($AnnualLangAllowance div 12 * $FTE), 1)"/>
                        </xsl:sequence>
                    </xsl:when>
                    <xsl:otherwise>0</xsl:otherwise>
                </xsl:choose>
            </xsl:variable>
            
            <xsl:choose>
                <xsl:when test="$Error = 'None'">
                    <xsl:variable name="TotalBaseEE" select="format-number(($AprEE + $LangEE + $NResEE) * $FTE, '0.00')"/>
                    <xsl:variable name="TotalLocalEE" select="this:ConvertWithDecimals($Precision, xs:decimal(($AprEE + $LangEE + $NResEE) * $FTE), $XRate)"/> 
                    <xsl:variable name="TotalBaseER" select="format-number(($AprER + $LangER + $NResER) * $FTE, '0.00')"/>
                    <xsl:variable name="TotalLocalER" select="this:ConvertWithDecimals($Precision, xs:decimal(($AprER + $LangER + $NResER) * $FTE), $XRate)"/>
                    
                    <!-- Retro line will be differences because it is not a subperiod -->
                    <xsl:variable name="IsRetroDiff" select="exists($RetroSource[fin:ret_IsSubPeriod = '0'])"/>

                    <fin:transaction fin:transactionID="{$TransID}">
                        <!--<MaxPayLine>
                            <xsl:copy-of select="$MaxPayLine"/>
                        </MaxPayLine>-->
                        <!--<RetDiff>
                            <xsl:copy-of select="$IsRetroDiff"/>
                        </RetDiff>-->
                        <!--<Retro>
                            <xsl:copy-of select="$RetroSource"/>
                        </Retro>-->
                        <fin:effectiveStartDate>
                            <xsl:value-of select="format-date($PayStart, '[Y0001]-[M01]-[D01]')"/>
                        </fin:effectiveStartDate>
                        <fin:effectiveEndDate>
                            <xsl:value-of select="format-date($PayEnd, '[Y0001]-[M01]-[D01]')"/>
                        </fin:effectiveEndDate>
                        <fin:lwopContribFlag>
                            <xsl:value-of select="$MaxPayLine[1]/fin:lwopContribFlag"/>
                        </fin:lwopContribFlag>
                        <fin:salaryInfo>
                            <fin:category>
                                <xsl:value-of select="$Category"/>
                            </fin:category>
                            <fin:grade>
                                <xsl:value-of select="$Grade"/>
                            </fin:grade>
                            <fin:step>
                                <xsl:value-of select="$Step"/>
                            </fin:step>
                        </fin:salaryInfo>
                        <fin:dutyStationCode>
                            <xsl:value-of select="$MaxPayLine[1]/fin:dutyStationCode"/>
                        </fin:dutyStationCode>
                        <fin:partTimePct>
                            <xsl:value-of
                                select="xs:decimal(this:GetOneValueOrOtherValue('partTimePct', 'partTimePct', $MaxPayLine, $RetroSource))"/>
                            <!--<xsl:value-of select="$MaxPayLine[1]/fin:partTimePct"/>-->
                        </fin:partTimePct>
                        <!--<RetSourcePCT>
                            <xsl:value-of select="$RetroSource/fin:partTimePct"/>
                        </RetSourcePCT>-->
                        <!-- USD is not in the list of currencies because it is an exchange rate table. There is no stand alone currency RDS -->
                        <fin:currencyCode>
                            <xsl:choose>
                                <xsl:when test="$CurCode = '840'">
                                    <xsl:text>USD</xsl:text>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:value-of
                                        select="$XRates/wd:XRates/x1:XRate[x1:Code = $CurCode][1]/x1:CurID"
                                    />
                                </xsl:otherwise>
                            </xsl:choose>
                        </fin:currencyCode> <fin:exchangeRate>
                            <xsl:value-of
                                select="xs:decimal(this:GetOneValueOrOtherValue('exchangeRate', 'exchangeRate', $MaxPayLine, $RetroSource))"/>
                            <!--<xsl:value-of select="$MaxPayLine[1]/fin:exchangeRate"/>-->
                        </fin:exchangeRate>
                        <!--<XRate>
                            <xsl:value-of select="$MaxPayLine/fin:exchangeRate"/>
                        </XRate>--> <fin:prRate>
                            <fin:localAmount>
                                <xsl:choose>
                                    <xsl:when test="$IsRetroDiff">
                                        <xsl:value-of
                                            select="this:ConvertWithDecimals($Precision, (xs:decimal($RetroSource/fin:APR_Annual_Current) * xs:decimal($FTE)), $XRate)"
                                        />
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <xsl:value-of
                                            select="this:ConvertWithDecimals($Precision, (xs:decimal($MaxApr) * xs:decimal($FTE)), $XRate)"
                                        />
                                    </xsl:otherwise>
                                </xsl:choose>
                            </fin:localAmount>
                            <!-- Hard coding 2 decimal precisions and conversion rate of 1 because this is USD -->
                            <fin:baseAmount>
                                <xsl:choose>
                                    <xsl:when test="$IsRetroDiff">
                                        <xsl:value-of
                                            select="this:ConvertWithDecimals(2, (xs:decimal($RetroSource/fin:APR_Annual_Current) * xs:decimal($FTE)), 1)"
                                        />
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <xsl:value-of
                                            select="format-number((xs:decimal($MaxApr) * xs:decimal($FTE)), '0.00')"
                                        />
                                    </xsl:otherwise>
                                </xsl:choose>
                            </fin:baseAmount>
                        </fin:prRate> 
                            
                            <xsl:if test="$MonthlyLangAllowance != 0">
                                <languageAllowance>
                                    <localAmount>
                                        <xsl:value-of select="this:ConvertWithDecimals($Precision, xs:decimal($MonthlyLangAllowance), $XRate)"/>
                                    </localAmount>
                                    <baseAmount>
                                        <xsl:value-of select="format-number(xs:decimal($MonthlyLangAllowance), '0.00')"/>
                                    </baseAmount>
                                </languageAllowance>
                            </xsl:if>
                            
                             <fin:proratedRatio>
                            <xsl:value-of select="$FTE"/>
                        </fin:proratedRatio>
                            <fin:smTransaction>
                            <fin:smAdjustment>
                                <fin:localAmountSM>
                                    <xsl:value-of select="$TotalLocalEE"/>
                                </fin:localAmountSM>
                                <fin:baseAmountSM>
                                    <xsl:value-of select="$TotalBaseEE"/>
                                </fin:baseAmountSM>
                                <fin:localAmountOrg>
                                    <xsl:value-of select="$TotalLocalER"/>
                                </fin:localAmountOrg>
                                <fin:baseAmountOrg>
                                    <xsl:value-of select="$TotalBaseER"/>
                                </fin:baseAmountOrg>
                            </fin:smAdjustment>
                        </fin:smTransaction>
                        <!--<RetroSource>
                            <xsl:copy-of select="$RetroSource"/>
                        </RetroSource>-->
                        <!--<FTE>
                            <xsl:value-of select="$RetroSource/fin:partTimePct"/>
                        </FTE>
                        <Pay_FTE>
                            <xsl:value-of select="$pay_FTE=''"/>
                        </Pay_FTE>-->
                    </fin:transaction>
                    <!-- Need to add reversal on original values -->
                    <xsl:for-each select="$RetroSource">
                        <!--<xsl:variable name="RevAPRAmt" select="this:ConvertWithDecimals(2, (xs:decimal(fin:APR_Annual_Orig) + xs:decimal(fin:Lang_Annual_Orig) + xs:decimal(NRes_Annual_Orig)), 1.0)"/>-->
                        <xsl:variable name="RevAPRAmt" select="this:ConvertWithDecimals(2, xs:decimal(fin:APR_Annual_Orig + fin:Lang_Annual_Orig + fin:NRes_Annual_Orig), 1.0) * $FTE"/>
                        <xsl:variable name="RevLocAPRAmt" select="this:ConvertWithDecimals($Precision, xs:decimal(fin:APR_Annual_Orig + fin:Lang_Annual_Orig + fin:NRes_Annual_Orig * $FTE), $XRate)"/>
                        <xsl:variable name="RevEEAmt" select="this:ConvertWithDecimals(2, xs:decimal(fin:APR_EE_Orig + fin:Lang_EE_Orig + fin:NRes_EE_Orig), 1.0) * $FTE"/>
                        
                        <!--<xsl:variable name="RevEEAmt" select="1"/>--> 
                        <xsl:variable name="RevLocEEAmt" select="this:ConvertWithDecimals($Precision, xs:decimal(fin:APR_EE_Orig + fin:Lang_EE_Orig + fin:NRes_EE_Orig * $FTE), $XRate)"/>
                        <!--<xsl:variable name="RevLocEEAmt" select="2"/>--> 
                        <xsl:variable name="RevERAmt" select="this:ConvertWithDecimals(2, xs:decimal(fin:APR_ER_Orig + fin:Lang_ER_Orig + fin:NRes_ER_Orig), 1.0) * $FTE"/>
                        <!--<xsl:variable name="RevERAmt" select="1"/>-->
                        <xsl:variable name="RevLocERAmt" select="this:ConvertWithDecimals($Precision, xs:decimal(fin:APR_ER_Orig + fin:Lang_ER_Orig + fin:NRes_ER_Orig * $FTE), $XRate)"/>
                        <!--<xsl:variable name="RevLocERAmt" select="1"/>--> 
                        <xsl:variable name="TransID" select="@fin:transactionID"/> 
                        
                        <fin:transaction fin:retrosource="y" fin:transactionID="{$TransID}">
                            <!--<fin:transaction fin:transactionID="{$TransID}">-->
                            <!--<MaxPayLine>
                                <xsl:copy-of select="$MaxPayLine"/>
                            </MaxPayLine>-->
                            <!--<RetroSource>
                                <xsl:copy-of select="$RetroSource"/>
                            </RetroSource>-->
                            <!--<Precision>
                                <xsl:value-of select="$Precision"/>
                            </Precision>-->
                            <!--<APRAnn>
                                <xsl:value-of select="fin:APR_EE_Orig"/>
                            </APRAnn>-->
                            <!--<LangAnn>
                                <xsl:value-of select="fin:Lang_EE_Orig"/>
                            </LangAnn>-->
                            <!--<NResAnn>
                                <xsl:value-of select="fin:NRes_EE_Orig"/>
                            </NResAnn>--> 
                            <fin:effectiveStartDate>
                                <xsl:value-of select="format-date($PayStart, '[Y0001]-[M01]-[D01]')"/>
                            </fin:effectiveStartDate>
                            <fin:effectiveEndDate>
                                <xsl:value-of select="format-date($PayEnd, '[Y0001]-[M01]-[D01]')"/>
                            </fin:effectiveEndDate>
                            <fin:lwopContribFlag>
                                <xsl:value-of select="$MaxPayLine[1]/fin:lwopContribFlag"/>
                            </fin:lwopContribFlag>
                            <fin:salaryInfo>
                                <fin:category>
                                    <xsl:value-of select="$Category"/>
                                </fin:category>
                                <fin:grade>
                                    <xsl:value-of select="$Grade"/>
                                </fin:grade>
                                <fin:step>
                                    <xsl:value-of select="$Step"/>
                                </fin:step>
                            </fin:salaryInfo>
                            <fin:dutyStationCode>
                                <xsl:value-of select="$MaxPayLine[1]/fin:dutyStationCode"/>
                            </fin:dutyStationCode>
                            <fin:partTimePct>
                                <xsl:value-of
                                    select="xs:decimal(this:GetOneValueOrOtherValue('partTimePct', 'partTimePct', $MaxPayLine, $RetroSource))"/>
                                <!--<xsl:value-of select="$MaxPayLine[1]/fin:partTimePct"/>-->
                            </fin:partTimePct>
                            <!--<RetSourcePCT>
                            <xsl:value-of select="$RetroSource/fin:partTimePct"/>
                        </RetSourcePCT>-->
                            <!-- USD is not in the list of currencies because it is an exchange rate table. There is no stand alone currency RDS -->
                            <fin:currencyCode>
                                <xsl:choose>
                                    <xsl:when test="$CurCode = '840'">
                                        <xsl:text>USD</xsl:text>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <xsl:value-of select="$XRates/wd:XRates/x1:XRate[x1:Code = $CurCode][1]/x1:CurID"/>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </fin:currencyCode>
                            <fin:exchangeRate>
                                <xsl:value-of select="xs:decimal(this:GetOneValueOrOtherValue('exchangeRate', 'exchangeRate', $MaxPayLine, $RetroSource))"/>
                                <!--<xsl:value-of select="$MaxPayLine[1]/fin:exchangeRate"/>-->
                            </fin:exchangeRate>
                            <fin:prRate>
                                <fin:localAmount>
                                    <xsl:value-of select="-$RevLocAPRAmt"/>
                                </fin:localAmount> <fin:baseAmount>
                                    <xsl:value-of select="-$RevAPRAmt"/>
                                </fin:baseAmount>
                            </fin:prRate>
                            <fin:proratedRatio>
                                <xsl:value-of select="$FTE"/>
                            </fin:proratedRatio>
                            <fin:smTransaction>
                                <fin:smAdjustment>
                                    <fin:localAmountSM>
                                        <xsl:value-of select="-$RevLocEEAmt"/>
                                    </fin:localAmountSM>
                                    <fin:baseAmountSM>
                                        <xsl:value-of select="-$RevEEAmt"/>
                                    </fin:baseAmountSM>
                                    <fin:localAmountOrg>
                                        <xsl:value-of select="-$RevLocERAmt"/>
                                    </fin:localAmountOrg>
                                    <fin:baseAmountOrg>
                                        <xsl:value-of select="-$RevERAmt"/>
                                    </fin:baseAmountOrg>
                                </fin:smAdjustment>
                            </fin:smTransaction>
                        </fin:transaction>
                    </xsl:for-each>
                </xsl:when>
                <xsl:otherwise>
                    <meta:Error>
                        <meta:TransID>
                            <xsl:value-of select="$TransID"/>
                        </meta:TransID>
                        <meta:LineType>
                            <xsl:text>Normal</xsl:text>
                        </meta:LineType>
                        <meta:effectiveStartDate>
                            <xsl:value-of select="format-date($PayStart, '[Y0001]-[M01]-[D01]')"/>
                        </meta:effectiveStartDate>
                        <meta:effectiveEndDate>
                            <xsl:value-of select="format-date($PayEnd, '[Y0001]-[M01]-[D01]')"/>
                        </meta:effectiveEndDate>
                        <meta:MaxApr>
                            <xsl:value-of select="$MaxApr"/>
                        </meta:MaxApr>
                        <meta:Message>
                            <xsl:value-of select="$Error"/>
                        </meta:Message>
                        <!--<RetroLines>
                            <xsl:copy-of select="$RetLineByDate"/>
                        </RetroLines>
                        <RetroSource>
                            <xsl:copy-of select="$RetroSource"/>
                        </RetroSource>-->
                    </meta:Error>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>

        <!-- Adjustments -->
        <xsl:for-each select="$AdjPayLinesByDate">
            <xsl:variable name="AdjLangEE" select="sum($AdjPayLinesByDate/fin:Lang_EE)"/>
            <xsl:variable name="AdjLangER" select="sum($AdjPayLinesByDate/fin:Lang_ER)"/>
            <xsl:variable name="AdjNResER" select="sum($AdjPayLinesByDate/fin:NRes_EE)"/>
            <xsl:variable name="AdjNResEE" select="sum($AdjPayLinesByDate/fin:NRes_ER)"/>
            <xsl:variable name="AdjAprEE" select="sum($AdjPayLinesByDate/fin:APR_EE)"/>
            <xsl:variable name="AdjAprER" select="sum($AdjPayLinesByDate/fin:APR_ER)"/>

            <!-- Adjustments are by nature negative -->
            <xsl:variable name="AdjMaxApr" select="min($AdjPayLinesByDate/fin:baseAmount)"/>

            <!--<xsl:variable name="AdjTransID"
            select="$AdjPayLinesByDate[(fin:ret_APR_Orig * -1) = $AbsAdjMaxApr]/@fin:transactionID"/>-->

            <xsl:variable name="AdjTransID"
                select="$AdjPayLinesByDate[fin:baseAmount = $AdjMaxApr]/@fin:transactionID"/>


            <!-- if value didn't change adjustment values won't have a currency code -->
            <xsl:variable name="AdjCurCode">
                <xsl:choose>
                    <xsl:when test="$AdjPayLinesByDate[1]/fin:currencyCode">
                        <xsl:value-of select="$AdjPayLinesByDate[1]/fin:currencyCode"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$CurCode"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>

            <xsl:variable name="AdjXRate"
                select="xs:decimal($AdjPayLinesByDate[1]/fin:exchangeRate) * -1"/>

            <!-- USD is not in the list of currencies because it is an exchange rate table. There is no stand alone currency RDS -->
            <xsl:variable name="AdjPrecision">
                <xsl:choose>
                    <xsl:when test="$AdjCurCode = '840'">
                        <xsl:value-of select="xs:decimal(2)"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$XRates/wd:XRates/x1:XRate[x1:Code = $AdjCurCode][1]/x1:Prec"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>

            <xsl:variable name="AdjError">
                <xsl:choose>
                    <xsl:when test="$AdjCurCode = ''">
                        <xsl:text>Currency code not determined</xsl:text>
                    </xsl:when>
                    <xsl:when test="$AdjPrecision = ''">
                        <xsl:text>Currency Precision not determined</xsl:text>
                    </xsl:when>
                    <xsl:when test="not($AdjMaxApr)">
                        <xsl:text>No APR amount</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:text>None</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>


            <xsl:choose>
                <xsl:when test="$AdjError = 'None'">
                    <!--<fin:transaction fin:transactionID="{$AdjTransID}">-->
                    <fin:transaction fin:adjustment="Y" fin:transactionID="{$AdjTransID}">
                        <fin:effectiveStartDate>
                            <xsl:value-of select="format-date($PayStart, '[Y0001]-[M01]-[D01]')"/>
                        </fin:effectiveStartDate>
                        <fin:effectiveEndDate>
                            <xsl:value-of select="format-date($PayEnd, '[Y0001]-[M01]-[D01]')"/>
                        </fin:effectiveEndDate>
                        <fin:lwopContribFlag>
                            <xsl:value-of select="$AdjPayLinesByDate[1]/fin:lwopContribFlag"/>
                        </fin:lwopContribFlag>
                        <fin:salaryInfo>
                            <fin:category>
                                <xsl:value-of
                                    select="$AdjPayLinesByDate[1]/fin:salaryInfo/fin:category"/>
                            </fin:category>
                            <fin:grade>
                                <xsl:value-of
                                    select="$AdjPayLinesByDate[1]/fin:salaryInfo/fin:grade"/>
                            </fin:grade>
                            <fin:step>
                                <xsl:value-of select="$AdjPayLinesByDate[1]/fin:salaryInfo/fin:step"
                                />
                            </fin:step>
                        </fin:salaryInfo>
                        <fin:dutyStationCode>
                            <xsl:value-of select="$AdjPayLinesByDate[1]/fin:dutyStationCode"/>
                        </fin:dutyStationCode>
                        <fin:partTimePct>
                            <xsl:value-of select="($AdjPayLinesByDate[1]/fin:partTimePct * -1)"/>
                        </fin:partTimePct>

                        <!-- USD is not in the list of currencies because it is an exchange rate table. There is no stand alone currency RDS -->
                        <fin:currencyCode>
                            <xsl:choose>
                                <xsl:when test="$AdjCurCode = '840'">
                                    <xsl:text>USD</xsl:text>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:value-of select="$XRates/wd:XRates/x1:XRate[x1:Code = $AdjCurCode][1]/x1:CurID"/>
                                </xsl:otherwise>
                            </xsl:choose>
                        </fin:currencyCode>

                        <fin:exchangeRate>
                            <xsl:value-of select="($AdjPayLinesByDate[1]/fin:exchangeRate * -1)"/>
                        </fin:exchangeRate>

                        <fin:prRate>
                            <fin:localAmount>
                                <xsl:value-of
                                    select="this:ConvertWithDecimals($AdjPrecision, xs:decimal($AdjMaxApr), $AdjXRate)"
                                />
                            </fin:localAmount>
                            <fin:baseAmount>
                                <xsl:value-of select="format-number(xs:decimal($AdjMaxApr), '0.00')"
                                />
                            </fin:baseAmount>
                        </fin:prRate>
                        <fin:proratedRatio>
                            <xsl:value-of select="$pay_FTE"/>
                        </fin:proratedRatio>
                        <fin:smTransaction>
                            <fin:smAdjustment>
                                <fin:localAmountFullSM>
                                    <xsl:value-of
                                        select="this:ConvertWithDecimals($AdjPrecision, xs:decimal($AdjAprEE), $AdjXRate)"
                                    />
                                </fin:localAmountFullSM>
                                <fin:baseAmountFullSM>
                                    <xsl:value-of
                                        select="format-number(xs:decimal($AdjAprEE), '0.00')"/>
                                </fin:baseAmountFullSM>
                                <fin:localAmountFullOrg>
                                    <xsl:value-of
                                        select="this:ConvertWithDecimals($AdjPrecision, xs:decimal($AdjAprER), $AdjXRate)"
                                    />
                                </fin:localAmountFullOrg>
                                <fin:baseAmountFullOrg>
                                    <xsl:value-of
                                        select="format-number(xs:decimal($AdjAprER), '0.00')"/>
                                </fin:baseAmountFullOrg>
                            </fin:smAdjustment>
                        </fin:smTransaction>
                        <fin:remark>
                            <xsl:value-of
                                select="concat('Correction/Reversal for ', format-date($PayStart, '[D01]-[MN,*-3]-[Y0001]'), ' to ', format-date($PayEnd, '[D01]-[MN,*-3]-[Y0001]'))"
                            />
                        </fin:remark>
                    </fin:transaction>
                </xsl:when>
                <xsl:otherwise>
                    <meta:Error>

                        <!--<xsl:copy-of select="$AdjPayLinesByDate"/>-->

                        <meta:TransID>
                            <xsl:value-of select="$AdjTransID"/>
                        </meta:TransID>
                        <meta:LineType>
                            <xsl:text>Adjustment</xsl:text>
                        </meta:LineType>
                        <meta:effectiveStartDate>
                            <xsl:value-of select="format-date($PayStart, '[Y0001]-[M01]-[D01]')"/>
                        </meta:effectiveStartDate>
                        <meta:effectiveEndDate>
                            <xsl:value-of select="format-date($PayEnd, '[Y0001]-[M01]-[D01]')"/>
                        </meta:effectiveEndDate>
                        <meta:Message>
                            <xsl:value-of select="$AdjError"/>
                        </meta:Message>
                        <meta:Adjustments>
                            <xsl:copy-of select="$AdjPayLinesByDate"/>
                        </meta:Adjustments>
                    </meta:Error>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>

    </xsl:template>

    <xsl:template match="r1:Retro_Period | r1:Worker" mode="in-memory-copy"/>

    <xsl:template match="r1:Pay_Component" mode="in-memory-copy">
        <fin:PayComponent>
            <xsl:value-of select="r1:ID[@r1:type = 'WID']"/>
        </fin:PayComponent>
    </xsl:template>

    <xsl:template match="r1:prRate" mode="in-memory-copy">
        <xsl:element name="fin:{this:getElementName(local-name())}">
            <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy"/>
        </xsl:element>
    </xsl:template>

    <xsl:template match="r1:pay_LeaveType" mode="in-memory">
        <xsl:param name="ia.LeaveTypes"/>

        <xsl:element name="fin:{this:getElementName(local-name())}">
            <xsl:copy-of select="$ia.LeaveTypes"/>
        </xsl:element>
    </xsl:template>

    <!-- Uses value -->
    <xsl:template match="
            r1:category |
            r1:grade |
            r1:step |
            r1:pay_lwopContribFlag |
            r1:partTimePct |
            r1:Currency_Code |
            r1:exchangeRate |
            r1:baseAmount |
            r1:localAmount |
            r1:partTimePct" mode="in-memory-copy">
        <xsl:element name="fin:{this:getElementName(local-name())}">
            <xsl:value-of select="."/>
        </xsl:element>
    </xsl:template>

    <!-- Formats datetime to date -->
    <xsl:template match="
            r1:effectiveStartDate |
            r1:effectiveEndDate" mode="in-memory">
        <!-- 1967-09-10-07:00 -->

        <xsl:variable name="DTvalue" select="string(.)" as="xs:string"/>
        <xsl:element name="fin:{this:getElementName(local-name())}">
            <xsl:value-of select="$DTvalue"/>
        </xsl:element>
    </xsl:template>


    <!-- 
        This variable contains a mapping from input element name to output element name.  We can use this
        to provide common template handling of reference or value types without needing to produce a
        separate template for each.  Note that only element names that are different are necessary here.
    -->

    <xsl:variable name="ReplacementGroupElementMap" as="map(xs:string,xs:string)" select="
            map {
                'LVADCategory': 'category',
                'LVADGrade': 'grade',
                'LVADStep': 'step',
                'pay_category': 'category',
                'pay_grade': 'grade',
                'pay_step': 'step',
                'effectiveStartDate': 'effectiveStartDate',
                'effectiveEndDate': 'effectiveEndDate',
                'pay_lwopContribFlag': 'lwopContribFlag',
                'partTimePct': 'partTimePct',
                'Currency_Code': 'currencyCode',
                'exchangeRate': 'exchangeRate',
                'pay_Result_Line': 'transaction',
                'baseAmount': 'baseAmount'
            }"/>

    <!-- 
        Checks to see if map returns anything. If not uses local-name 
    -->
    <xsl:function name="this:getElementName" as="xs:string">
        <xsl:param name="ElementName" as="xs:string"/>

        <xsl:choose>
            <xsl:when test="$ReplacementGroupElementMap($ElementName)">
                <xsl:sequence select="$ReplacementGroupElementMap($ElementName)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:sequence select="$ElementName"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

    <!-- Calculate local amounts -->
    <xsl:function name="this:ConvertWithDecimals" as="xs:decimal">
        <xsl:param name="Precision" as="xs:integer"/>
        <xsl:param name="Value" as="xs:decimal"/>
        <xsl:param name="exchangeRate" as="xs:decimal"/>

        <xsl:choose>
            <xsl:when test="xs:integer($Precision) = 0">
                <xsl:value-of
                    select="format-number(xs:decimal($Value) * xs:decimal($exchangeRate), '0')"/>
            </xsl:when>
            <xsl:when test="xs:integer($Precision) = 1">
                <xsl:value-of
                    select="format-number(xs:decimal($Value) * xs:decimal($exchangeRate), '0.0')"/>
            </xsl:when>
            <xsl:when test="xs:integer($Precision) = 2">
                <xsl:value-of
                    select="format-number(xs:decimal($Value) * xs:decimal($exchangeRate), '0.00')"/>
            </xsl:when>
            <xsl:when test="xs:integer($Precision) = 3">
                <xsl:value-of
                    select="format-number(xs:decimal($Value) * xs:decimal($exchangeRate), '0.000')"
                />
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>0</xsl:text>
            </xsl:otherwise>
        </xsl:choose>


    </xsl:function>

    <!-- Conditionally retrieves element value or retro value -->
    <xsl:function name="this:GetOneValueOrOtherValue" as="xs:string?">
        <xsl:param name="SecondaryNodeName" as="xs:string"/>
        <xsl:param name="PrimaryNodeName" as="xs:string"/>
        <xsl:param name="SecondaryElement" as="element()?"/>
        <xsl:param name="PrimaryElement" as="element()?"/>

        <xsl:choose>
            <xsl:when test="$PrimaryElement/fin:*[local-name() = $PrimaryNodeName]">
                <xsl:sequence
                    select="xs:string(max(xs:decimal($PrimaryElement/fin:*[local-name() = $PrimaryNodeName])))"
                />
            </xsl:when>
            <xsl:when test="$SecondaryElement/fin:*[local-name() = $SecondaryNodeName]">
                <xsl:sequence
                    select="xs:string(max(xs:decimal($SecondaryElement/fin:*[local-name() = $SecondaryNodeName])))"
                />
            </xsl:when>
            <xsl:otherwise>
                <xsl:sequence select="'0'"/>
            </xsl:otherwise>
        </xsl:choose>

    </xsl:function>


</xsl:stylesheet>
