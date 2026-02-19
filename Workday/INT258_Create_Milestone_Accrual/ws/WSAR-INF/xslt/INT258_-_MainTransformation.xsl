<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tdf="urn:com.workday/tdf" exclude-result-prefixes="xs"
    xmlns:wd="urn:com.workday/bsvc" expand-text="yes" version="3.0">

    <xsl:accumulator name="WorkersCounter" as="xs:integer" initial-value="0" streamable="yes">
        <xsl:accumulator-rule match="tdf:worker" select="$value + 1"/>
    </xsl:accumulator>

    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="WorkersCounter"/>
    <xsl:mode streamable="no" name="noStreambleRenderHeader" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="noStreamble" on-no-match="shallow-skip"/>




    <xsl:output indent="yes"/>

    <xsl:param name="CurrentDate" select="current-date() => format-date('[Y0001]-[M01]-[D01]')"/>
    <xsl:param name="CutoverMilestoneDate"/>

    <xsl:template match="DISRoot | tdf:Worker">
        <Workers>
            <xsl:apply-templates select="tdf:worker/copy-of()" mode="noStreambleRenderHeader"/>
        </Workers>
    </xsl:template>

    <xsl:template match="tdf:worker" mode="noStreambleRenderHeader">
        <!-- Generate header for first with use of accumulators -->
        <!-- This is good example of how to use a cannon to kill a mosquito -->
        <xsl:if test="accumulator-before('WorkersCounter') eq 1">
            <Header>
                <xsl:variable name="WorkerSample">
                    <xsl:apply-templates select="./copy-of()" mode="noStreamble"/>
                </xsl:variable>

                <xsl:for-each select="$WorkerSample/Worker/*">
                    <xsl:variable name="NodeName" select="./node-name() => string()"/>

                    <xsl:element name="{$NodeName}">{$NodeName => translate('_', ' ')}</xsl:element>
                </xsl:for-each>
            </Header>
        </xsl:if>

        <xsl:apply-templates select="./copy-of()" mode="noStreamble"/>
    </xsl:template>

    <xsl:template match="tdf:worker" mode="noStreamble">
        <Worker>

            <!--++++++++++++++++++++ Variables ++++++++++++++++++++++++-->

            <xsl:variable name="Events">
                <xsl:apply-templates select="tdf:Time_Off_Entry" mode="#current"/>
                <xsl:apply-templates select="tdf:LoA/tdf:Leave_Request_Event" mode="#current"/>
                <xsl:apply-templates select="tdf:WIGI_Review" mode="#current"/>
            </xsl:variable>

            <!-- DUBUG EventsList VARIABLE-->
            <!--            <DEBUG_Events>
                <xsl:copy-of select="$Events"/>
            </DEBUG_Events>-->

            <xsl:variable name="CutoverMilestoneDate" select="$CutoverMilestoneDate => format-date('[Y0001]-[M01]-[D01]')"/>

            <xsl:variable name="LastMilestoneDate" select="tdf:Milestone_Last_Date => format-date('[Y0001]-[M01]-[D01]')"/>

            <xsl:variable name="MilestoneYearCounter" select="
                    if (tdf:Milestone_Year_Counter) then
                        tdf:Milestone_Year_Counter
                    else
                        0"/>

            <xsl:variable name="DeltaNextMilestoneYearCounter" select="
                    if ($MilestoneYearCounter != 0) then
                        5
                    else
                        10"/>

            <!-- Calculations -->
            <xsl:variable name="NextMilestoneDateWithoutUsedDays" select="
                    xs:date($LastMilestoneDate) +
                    xs:yearMonthDuration(concat('P', $DeltaNextMilestoneYearCounter, 'Y'))
                    "/>

            <!-- Count Next Milestone Date and used days -->
            <xsl:variable name="MilestoneFunctionResult">
                <xsl:copy-of select="
                        wd:countNextMilestoneDate(
                        $NextMilestoneDateWithoutUsedDays,
                        $NextMilestoneDateWithoutUsedDays,
                        0,
                        $Events
                        )"/>
            </xsl:variable>

            <xsl:variable name="NextMilestoneDate" select="$MilestoneFunctionResult/NextMilestoneDate"/>
            <xsl:variable name="NextMilestoneYearCounter" select="$MilestoneYearCounter + $DeltaNextMilestoneYearCounter"/>

            <xsl:variable name="DateCriteriaFulfilled" select="xs:date($CutoverMilestoneDate) &gt;= xs:date($NextMilestoneDate)"/>
            <xsl:variable name="MilestoneIncludedFlag" select="tdf:Milestone_Excluded => xs:boolean() => not()"/>
            <xsl:variable name="NotOver40" select="$NextMilestoneYearCounter &lt;= 40"/>

            <xsl:variable name="EligibilityForMilestone" select="$DateCriteriaFulfilled and $MilestoneIncludedFlag and $NotOver40"/>


            <!--++++++++++++++++++++ OUTPUT FIELDS ++++++++++++++++++++++++-->


            <Employee_ID>{tdf:Worker/tdf:Employee_ID}</Employee_ID>

            <Date_Criteria_Fulfilled>
                <xsl:value-of select="$DateCriteriaFulfilled"/>
            </Date_Criteria_Fulfilled>

            <Milestone_Included_Flag>
                <xsl:value-of select="$MilestoneIncludedFlag"/>
            </Milestone_Included_Flag>

            <Not_Over_40>
                <xsl:value-of select="$NotOver40"/>
            </Not_Over_40>

            <Eligibility_For_Milestone>
                <xsl:value-of select="$EligibilityForMilestone"/>
            </Eligibility_For_Milestone>

            <Last_Milestone_Date>
                <xsl:value-of select="$LastMilestoneDate"/>
            </Last_Milestone_Date>
            <Milestone_Year_Counter>
                <xsl:value-of select="$MilestoneYearCounter"/>
            </Milestone_Year_Counter>
            <Delta_Next_Milestone_Year_Counter>
                <xsl:value-of select="$DeltaNextMilestoneYearCounter"/>
            </Delta_Next_Milestone_Year_Counter>

            <Cutover_Milestone_Date>
                <xsl:value-of select="xs:date($CutoverMilestoneDate)"/>
            </Cutover_Milestone_Date>

            <Next_Milestone_Date>
                <xsl:value-of select="$NextMilestoneDate"/>
            </Next_Milestone_Date>
            <Next_Milestone_Year_Counter>
                <xsl:value-of select="$NextMilestoneYearCounter"/>
            </Next_Milestone_Year_Counter>
            <Used_Days>
                <xsl:value-of select="$Events/Event[StartDate &lt;= $NextMilestoneDate]/Days => sum() => ceiling()"/>
            </Used_Days>

            <!-- TimeOff -->
            <xsl:variable name="TimeOffList">
                <xsl:for-each select="$Events/Event[Type eq 'TimeOff' and StartDate &lt;= $NextMilestoneDate]">
                    <TimeOff>
                        <xsl:value-of select="
                                concat(
                                'WID: ', WID, ' - ',
                                StartDate,
                                ' - ',
                                Days
                                )
                                "/>
                    </TimeOff>
                </xsl:for-each>
            </xsl:variable>

            <TimeOff_List>
                <xsl:value-of select="$TimeOffList/TimeOff => string-join('&#xa;')"/>
            </TimeOff_List>

            <TimeOff_Days>
                <xsl:value-of select="$Events/Event[Type eq 'TimeOff' and StartDate &lt;= $NextMilestoneDate]/Days => sum() => ceiling()"/>
            </TimeOff_Days>

            <!-- Leave Of Absence -->
            <xsl:variable name="LoAList">
                <xsl:for-each select="$Events/Event[Type eq 'LoA' and StartDate &lt;= $NextMilestoneDate]">
                    <LoA>
                        <xsl:value-of select="
                                concat(
                                'WID: ', WID, ' - ',
                                ' ', Descriptor,
                                StartDate, ' - ', EndDate,
                                ' - ', DaysInText
                                )
                                "/>
                    </LoA>
                </xsl:for-each>
            </xsl:variable>

            <LOA_List>
                <xsl:value-of select="$LoAList/LoA => string-join('&#xa;')"/>
            </LOA_List>

            <LOA_Days>
                <xsl:value-of select="$Events/Event[Type eq 'LoA' and StartDate &lt;= $NextMilestoneDate]/Days => sum()"/>
            </LOA_Days>

            <!-- WIGI  -->
            <xsl:variable name="WIGIList">
                <xsl:for-each select="$Events/Event[Type eq 'WIGI' and StartDate &lt;= $NextMilestoneDate]">
                    <WIGI>
                        <xsl:value-of select="
                                concat(
                                'WID: ', WID, ' - ',
                                StartDate, ' - ', EndDate,
                                ' - ',
                                RatingInText,
                                ' - ',
                                Days
                                )
                                "/>
                    </WIGI>
                </xsl:for-each>
            </xsl:variable>

            <WIGI_List>
                <xsl:value-of select="$WIGIList/WIGI => string-join('&#xa;')"/>
            </WIGI_List>

            <WIGI_Days>
                <xsl:value-of select="$Events/Event[Type eq 'WIGI' and StartDate &lt;= $NextMilestoneDate]/Days => sum()"/>
            </WIGI_Days>

            <Company>{tdf:Company/@tdf:Descriptor}</Company>
            <Region>{tdf:Region}</Region>
            <Duty_Station>{tdf:Duty_Station/@tdf:Descriptor}</Duty_Station>
            <Supervisory_Organization>{tdf:Supervisory_Organization/@tdf:Descriptor}</Supervisory_Organization>

            <!--            <DEBUG_Fuction>
                <xsl:copy-of select="
                        wd:countNextMilestoneDate(
                        $NextMilestoneDateWithoutUsedDays,
                        $NextMilestoneDateWithoutUsedDays,
                        0,
                        $Events
                        )"/>
            </DEBUG_Fuction>-->

        </Worker>
    </xsl:template>

    <xsl:function name="wd:countNextMilestoneDate">
        <xsl:param name="OriginalEndDate"/>
        <xsl:param name="AssumedEndDate"/>
        <xsl:param name="AssumedNumberOfDays"/>
        <xsl:param name="Events"/>

        <xsl:variable name="CoundDays" select="$Events/Event[StartDate &lt;= $AssumedEndDate]/Days => sum()"/>
        <xsl:variable name="NewAssumedEndDate" select="xs:date($OriginalEndDate) + xs:dayTimeDuration(concat('P', ceiling($CoundDays), 'D'))"/>

        <!--        <DEBUG_InputParams>
            <OriginalEndDate>{$OriginalEndDate}</OriginalEndDate>
            <AssumedEndDate>{$AssumedEndDate}</AssumedEndDate>
            <NewPredictEndDate>{$NewAssumedEndDate}</NewPredictEndDate>
            <AssumedNumberOfDays>{$AssumedNumberOfDays}</AssumedNumberOfDays>
            <CoundDays>{$CoundDays}</CoundDays>
        </DEBUG_InputParams>-->

        <xsl:choose>
            <xsl:when test="$CoundDays eq $AssumedNumberOfDays">
                <xsl:sequence>
                    <NextMilestoneDate>
                        <xsl:value-of select="$AssumedEndDate"/>
                    </NextMilestoneDate>
                </xsl:sequence>
            </xsl:when>
            <xsl:otherwise>

                <xsl:sequence select="
                        wd:countNextMilestoneDate(
                        $OriginalEndDate,
                        $NewAssumedEndDate,
                        $CoundDays,
                        $Events
                        )"/>

            </xsl:otherwise>
        </xsl:choose>

    </xsl:function>


    <xsl:template match="tdf:Time_Off_Entry" mode="noStreamble">
        <Event>
            <WID>{@wd:IID}</WID>
            <StartDate>
                <xsl:value-of select="tdf:Date => format-date('[Y0001]-[M01]-[D01]')"/>
            </StartDate>
            <Days>
                <xsl:value-of select="tdf:Units"/>
            </Days>
            <Type>
                <xsl:text>TimeOff</xsl:text>
            </Type>
        </Event>
    </xsl:template>

    <xsl:template match="tdf:LoA/tdf:Leave_Request_Event" mode="noStreamble">

        <xsl:variable name="StartDate" select="tdf:Start_Date => format-date('[Y0001]-[M01]-[D01]')"/>
        <xsl:variable name="EndDate" select="tdf:End_Date => format-date('[Y0001]-[M01]-[D01]')"/>

        <xsl:variable name="Days" select="xs:integer((xs:dayTimeDuration('P1D') + xs:date($EndDate) - xs:date($StartDate)) div xs:dayTimeDuration('P1D'))"/>

        <Event>
            <WID>{tdf:Event/tdf:ID[@tdf:type eq 'WID']}</WID>
            <StartDate>{$StartDate}</StartDate>
            <EndDate>{$EndDate}</EndDate>
            <Days>{$Days}</Days>
            <DaysInText>{tdf:Total_Days_on_Leave}</DaysInText>
            <Descriptor>{tdf:Event/@tdf:Descriptor}</Descriptor>
            <Type>LoA</Type>
        </Event>
    </xsl:template>

    <xsl:template match="tdf:WIGI_Review" mode="noStreamble">
        <xsl:variable name="RatingInText" select="tdf:Review_Sections/tdf:Section_Rating_-_Manager/tdf:Rating"/>

        <xsl:variable name="RatingInMonths">
            <xsl:analyze-string select="$RatingInText" regex="\D*(\d)*\D*">

                <xsl:matching-substring>
                    <xsl:value-of select="regex-group(1)"/>
                </xsl:matching-substring>

            </xsl:analyze-string>
        </xsl:variable>

        <xsl:variable name="StartDate" select="tdf:Start_Date"/>
        <xsl:variable name="EndDate" select="xs:date($StartDate) + xs:yearMonthDuration(concat('P', $RatingInMonths, 'M'))"/>

        <xsl:variable name="Days" select="xs:integer((xs:date($EndDate) - xs:date($StartDate)) div xs:dayTimeDuration('P1D'))"/>

        <Event>
            <WID>{@wd:IID}</WID>
            <StartDate>{$StartDate}</StartDate>
            <EndDate>{$EndDate}</EndDate>
            <RatingInText>{$RatingInText}</RatingInText>
            <RatingInMonths>{$RatingInMonths}</RatingInMonths>
            <Days>{$Days}</Days>
            <Type>WIGI</Type>
        </Event>
    </xsl:template>

</xsl:stylesheet>
