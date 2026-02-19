<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tdf="urn:com.workday/tdf" exclude-result-prefixes="xs"
    xmlns:wd="urn:com.workday/bsvc" expand-text="yes" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="noStreamble" on-no-match="shallow-skip"/>

    <xsl:output indent="yes"/>

    <xsl:param name="CurrentDate" select="current-date() => format-date('[Y0001]-[M01]-[D01]')"/>
    <xsl:param name="CutoverMilestoneDate"/>

    <xsl:template match="DISRoot | tdf:Worker">
        <Workers>
            <xsl:apply-templates select="tdf:worker/copy-of()" mode="noStreamble"/>
        </Workers>
    </xsl:template>

    <xsl:template match="tdf:worker" mode="noStreamble">
        <Worker>
            <xsl:variable name="Stage1">
                <Days>
                    <xsl:apply-templates select="tdf:Time_Off_Entry" mode="#current"/>
                    <xsl:apply-templates select="tdf:LoA/tdf:Leave_Request_Event" mode="#current"/>
                    <xsl:apply-templates select="tdf:WIGI_Review" mode="#current"/>
                </Days>
            </xsl:variable>

            <xsl:variable name="Stage2">
                <Days>

                    <xsl:for-each-group select="$Stage1/Days/Day" group-by="Date">
                        <Day>
                            <Date>
                                <xsl:value-of select="Date"/>
                            </Date>
                            <xsl:variable name="sumWeight" select="sum(current-group()/Weight)"/>

                            <xsl:choose>
                                <xsl:when test="$sumWeight &gt;= 1">
                                    <Amount>
                                        <xsl:text>1</xsl:text>
                                    </Amount>
                                </xsl:when>
                                <xsl:when test="$sumWeight eq 0.5">
                                    <Amount>
                                        <xsl:text>0.5</xsl:text>
                                    </Amount>
                                </xsl:when>
                                <xsl:when test="$sumWeight eq 0"/>

                                <xsl:otherwise>
                                    <Error>
                                        <Date>
                                            <xsl:value-of select="current-grouping-key()"/>
                                        </Date>
                                        <Scope>
                                            <xsl:value-of select="."/>
                                        </Scope>
                                    </Error>
                                </xsl:otherwise>

                            </xsl:choose>

                        </Day>
                    </xsl:for-each-group>
                </Days>
            </xsl:variable>

            <!--<Stage1>
                <xsl:copy-of select="$Stage1"/>
            </Stage1>-->

            <!--            <Stage2>
                <xsl:copy-of select="$Stage2"/>
            </Stage2>-->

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
                <xsl:copy-of select="wd:countNextMilestoneDate(
                    $NextMilestoneDateWithoutUsedDays,
                    $NextMilestoneDateWithoutUsedDays,
                    0,
                    $Stage2
                    )"/>
            </xsl:variable>
       
            <xsl:variable name="NextMilestoneDate" select="$MilestoneFunctionResult/NextMilestoneDate"/>

            <xsl:variable name="EligibilityForMilestone" select="xs:date($CutoverMilestoneDate) &gt;= xs:date($NextMilestoneDate)"/>
            
            <xsl:variable name="NextMilestoneYearCounter" select="$MilestoneYearCounter + $DeltaNextMilestoneYearCounter"/>
            
            <EmployeeID>{tdf:Worker/tdf:Employee_ID}</EmployeeID>
            
            <EligibilityForMilestone>
                <xsl:value-of select="$EligibilityForMilestone"/>
            </EligibilityForMilestone>

            <LastMilestoneDate>
                <xsl:value-of select="$LastMilestoneDate"/>
            </LastMilestoneDate>
            <MilestoneYearCounter>
                <xsl:value-of select="$MilestoneYearCounter"/>
            </MilestoneYearCounter>
            <DeltaNextMilestoneYearCounter>
                <xsl:value-of select="$DeltaNextMilestoneYearCounter"/>
            </DeltaNextMilestoneYearCounter>

            <CutoverMilestoneDate>
                <xsl:value-of select="xs:date($CutoverMilestoneDate)"/>
            </CutoverMilestoneDate>

            <NextMilestoneDate>
                <xsl:value-of select="$NextMilestoneDate"/>
            </NextMilestoneDate>
            <NextMilestoneYearCounter>
                <xsl:value-of select="$NextMilestoneYearCounter"/>
            </NextMilestoneYearCounter>
            <UsedDays>
                <xsl:value-of select="$Stage1/Days/Day[Date &lt;= $NextMilestoneDate]/Weight => sum() => ceiling()"/>
            </UsedDays>

            <!-- TimeOff -->
            <xsl:variable name="TimeOffList">
                <xsl:for-each select="tdf:Time_Off_Entry[tdf:Date &lt;= $NextMilestoneDate]">
                    <TimeOff>
                        <xsl:value-of select="
                                concat(
                                'WID: ', @wd:IID, ' - ',
                                tdf:Date, ' - ', tdf:Units)"/>
                    </TimeOff>
                </xsl:for-each>
            </xsl:variable>

            <TimeOffList>
                <xsl:value-of select="$TimeOffList/TimeOff => string-join('&#xa;')"/>
            </TimeOffList>

            <TimeOffDays>
                <xsl:value-of select="$Stage1/Days/Day[Type eq 'TimeOff' and Date &lt;= $NextMilestoneDate]/Weight => sum() => ceiling()"/>
            </TimeOffDays>

            <!-- Leave Of Absence -->
            <xsl:variable name="LoAList">
                <xsl:for-each select="tdf:LoA/tdf:Leave_Request_Event[tdf:Start_Date &lt;= $NextMilestoneDate]">
                    <LoA>
                        <xsl:value-of select="
                                concat(
                                'WID: ', tdf:Event/tdf:ID[@tdf:type eq 'WID'], ' - ',
                                tdf:Event/@tdf:Descriptor, ' ', tdf:Start_Date, ' - ', tdf:End_Date),
                                ' - ', tdf:Total_Days_on_Leave
                                "/>
                    </LoA>
                </xsl:for-each>
            </xsl:variable>

            <LoAList>
                <xsl:value-of select="$LoAList/LoA => string-join('&#xa;')"/>
            </LoAList>

            <LoADays>
                <xsl:value-of select="$Stage1/Days/Day[Type eq 'LoA' and Date &lt;= $NextMilestoneDate]/Weight => sum()"/>
            </LoADays>

            <!-- WIGI  -->
            <xsl:variable name="WIGIList">
                <xsl:for-each select="tdf:WIGI_Review[tdf:Start_Date &lt;= $NextMilestoneDate]">
                    <WIGI>
                        <xsl:value-of select="
                                concat(
                                'WID: ', @wd:IID, ' - ',
                                tdf:Start_Date, ' - ', tdf:End_Date),
                                ' - ',
                                days-from-duration(xs:date(tdf:End_Date) - xs:date(tdf:Start_Date) + xs:dayTimeDuration('P1D')
                                )
                                "/>
                    </WIGI>
                </xsl:for-each>
            </xsl:variable>

            <WIGIList>
                <xsl:value-of select="$WIGIList/WIGI => string-join('&#xa;')"/>
            </WIGIList>

            <WigiDays>
                <xsl:value-of select="$Stage1/Days/Day[Type eq 'WIGI' and Date &lt;= $NextMilestoneDate]/Weight => sum()"/>
            </WigiDays>

            <Company>{tdf:Company/@tdf:Descriptor}</Company>
            <Region>{tdf:Region}</Region>
            <DutyStation>{tdf:Duty_Station/@tdf:Descriptor}</DutyStation>
            <SupervisoryOrganization>{tdf:Supervisory_Organization/@tdf:Descriptor}</SupervisoryOrganization>

        </Worker>
    </xsl:template>
    
    <xsl:function name="wd:countNextMilestoneDate">
        <xsl:param name="OriginalEndDate"/>
        <xsl:param name="AssumedEndDate"/>
        <xsl:param name="AssumedNumberOfDays"/>
        <xsl:param name="DaysList"/>
        
        <xsl:variable name="CoundDays" select="$DaysList/Days/Day[Date &lt;= $AssumedEndDate]/Amount => sum()"/>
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
                
                <xsl:sequence select="wd:countNextMilestoneDate(
                    $OriginalEndDate,
                    $NewAssumedEndDate,
                    $CoundDays,
                    $DaysList
                    )"/>
            </xsl:otherwise>
        </xsl:choose>
        
    </xsl:function>


    <xsl:template match="tdf:Time_Off_Entry" mode="noStreamble">
        <Day>
            <Date>
                <xsl:value-of select="tdf:Date => format-date('[Y0001]-[M01]-[D01]')"/>
            </Date>
            <Weight>
                <xsl:value-of select="tdf:Units"/>
            </Weight>
            <Type>
                <xsl:text>TimeOff</xsl:text>
            </Type>
        </Day>
    </xsl:template>

    <xsl:template match="tdf:LoA/tdf:Leave_Request_Event" mode="noStreamble">
        <xsl:call-template name="iterateByDates">
            <xsl:with-param name="startDate" select="tdf:Start_Date"/>
            <xsl:with-param name="endDate" select="tdf:End_Date"/>
            <xsl:with-param name="weight" select="1"/>
            <xsl:with-param name="type" select="'LoA'"/>
        </xsl:call-template>
    </xsl:template>

    <xsl:template match="tdf:WIGI_Review" mode="noStreamble">
        <xsl:call-template name="iterateByDates">
            <xsl:with-param name="startDate" select="tdf:Start_Date"/>
            <xsl:with-param name="endDate" select="tdf:End_Date"/>
            <xsl:with-param name="weight" select="1"/>
            <xsl:with-param name="type" select="'WIGI'"/>
        </xsl:call-template>
    </xsl:template>

    <xsl:template name="iterateByDates">
        <xsl:param name="startDate"/>
        <xsl:param name="endDate"/>
        <xsl:param name="type"/>
        <xsl:param name="weight"/>

        <xsl:variable name="numberDays" select="xs:integer((xs:date($endDate) - xs:date($startDate)) div xs:dayTimeDuration('P1D'))"/>

        <xsl:for-each select="0 to $numberDays">
            <xsl:variable name="nextDay" select="xs:date($startDate) + (xs:dayTimeDuration(concat('P', ., 'D')))"/>"/> <Day>
                <Date>
                    <xsl:value-of select="$nextDay"/>
                </Date>
                <Weight>
                    <xsl:value-of select="$weight"/>
                </Weight>
                <Type>
                    <xsl:value-of select="$type"/>
                </Type>
            </Day>
        </xsl:for-each>

    </xsl:template>

</xsl:stylesheet>
