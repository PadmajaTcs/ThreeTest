<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:ssk="urn:com.workday.custom.ssk.common"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube" xmlns:ctx="java:com.capeclear.mediation.MediationContext" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" version="3.0"
    expand-text="yes">

    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(), 'sskXsltLibFlexLogMessages')" static="yes"/>

<!--    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/H:/Studio/Default/INT_ICSC_Allowances/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>-->


    <!--
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibFlexLogMessages')" static="yes"/>

		FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
	
		Comment out the parameter definitions above for sskXsltLibMessage and then uncomment the one below.
		Update the file path to be accurate for your system and workspace.  The ones given below illustrate a Windows-based PC, MAC, and the VCR default workspace (for consultants) respectively.	
		
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/C:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/H:/Studio/Default/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>

    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/C:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/H:/Studio/Default/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>
    -->

    <!-- 
    	This is essential and do not remove the following line of code.  
    	
    	The XSLT library of message-logging functions is included based on the static param above.
    	The param contains the path to the library file, and it is evaluated before the stylesheet is compiled so it can be set dynamically.
    -->
    <xsl:include _href="{$sskXsltLibFlexLogMessages}"/>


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

    <xsl:key name="DutyStationAttributesMap" match="Results/wd:Report_Data/wd:Report_Entry[wd:Duty_Station]" use="wd:Code"/>

    <xsl:template match="Results">
        <Requests>
            <xsl:apply-templates/>
        </Requests>
    </xsl:template>

    <xsl:template match="Results/root/dataroot/dataXML">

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

        <xsl:variable name="FileEffectiveDate" select="asofdate => wd:ConvertDate()"/>

        <xsl:variable name="PTAllow" select="PTAllow"/>
        <xsl:variable name="Percentage" select="
                if ($PTAllow != '') then
                    $PTAllow
                else
                    '0'"/>

        <xsl:variable name="StartDate" select="
                if ($Percentage eq '0') then
                    $FileEffectiveDate
                else
                    PTA_Eff_date => wd:ConvertDate()
                "/>

        <xsl:variable name="OriginalDate" select="PTA_Orig_date => wd:ConvertDate()"/>
        <xsl:variable name="EligibilityDate" select="PTA_Entitle_date => wd:ConvertDate()"/>

        <xsl:variable name="DutyStationAttributesID" select="key('DutyStationAttributesMap', $Alpha3)/wd:ReferenceID"/>
        <xsl:variable name="DutyStationAttributesCustomObjectsAll" select="key('DutyStationAttributesMap', $Alpha3)/wd:Post_Adjustment_Transitional_Allowance_Details_group"/>
        <xsl:variable name="DutyStationAttributesCustomObjectsOpen" select="key('DutyStationAttributesMap', $Alpha3)/wd:Post_Adjustment_Transitional_Allowance_Details_group[empty(wd:PTA_EndDate)]"/>

        <xsl:variable name="CustomOrganizationReferenceString" select="'Custom_Organization_Reference_ID=' || $DutyStationAttributesID"/>

        <xsl:variable name="DutyStationInfo" select="
                [$DutyStation, $DutyStationAttributesID, $Country, $FullCountry] => distinct-values() => string-join(' - ')
                "/>

        <CustomObject>

            <DutyStation>{$DutyStation}</DutyStation>
            <DutyStationInfo>{$DutyStationInfo}</DutyStationInfo>
            <Alpha3>{$Alpha3}</Alpha3>

            <PTAllow>{$PTAllow}</PTAllow>
            <Percentage>{$Percentage}</Percentage>
            <StartDate>{$StartDate}</StartDate>
            <OriginalDate>{$OriginalDate}</OriginalDate>
            <EligibilityDate>{$EligibilityDate}</EligibilityDate>
            <FileEffectiveDate>{$FileEffectiveDate}</FileEffectiveDate>

            <DubugData>
                <DutyStationAttributesID>{$DutyStationAttributesID}</DutyStationAttributesID>
                <CFNumber>{count($DutyStationAttributesCustomObjectsAll)}</CFNumber>
                <CFNumberOfOpen>{count($DutyStationAttributesCustomObjectsOpen)}</CFNumberOfOpen>
                <!--                    <CFListAll>
                        <xsl:copy-of select="$DutyStationAttributesCustomObjects"/>
                    </CFListAll>-->
                <CFListOpen>
                    <xsl:copy-of select="$DutyStationAttributesCustomObjectsOpen"/>
                </CFListOpen>
            </DubugData>

            <CloseOpenedRows/>
            <!-- Close All open rows -->
            <xsl:for-each select="$DutyStationAttributesCustomObjectsOpen">

                <xsl:variable name="CloseCustomObjectFalse">
                    <xsl:choose>
                        <!-- Do not update old rows if you with the same value.  -->
                        <xsl:when test="wd:PTA_Percentage eq $Percentage">
                            <xsl:text>False</xsl:text>
                        </xsl:when>
                        <!-- Close the row with the diffrent Start Date that you want to update.  -->
                        <xsl:when test="contains(wd:PTA_StartDate, $StartDate) eq false()">
                            <xsl:text>True</xsl:text>
                        </xsl:when>
                    </xsl:choose>
                </xsl:variable>

                <xsl:if test="$CloseCustomObjectFalse eq 'True'">

                    <xsl:variable name="EndDate" select="$StartDate => wd:LastDayOfPreviousMonth()"/>

                    <xsl:call-template name="Request">
                        <xsl:with-param name="Log_DutyStationID" select="$DutyStationAttributesID"/>
                        <xsl:with-param name="Log_DutyStationInfo" select="$DutyStationInfo"/>
                        <xsl:with-param name="StartDate" select="wd:PTA_StartDate"/>
                        <xsl:with-param name="OriginalDate" select="wd:PTA_OriginalDate"/>
                        <xsl:with-param name="EndDate" select="$EndDate"/>
                        <xsl:with-param name="EligibilityDate" select="wd:PTA_EligibilityDate"/>
                        <xsl:with-param name="Percentage" select="wd:PTA_Percentage"/>
                        <xsl:with-param name="ReferenceString" select="$CustomOrganizationReferenceString"/>
                    </xsl:call-template>
                </xsl:if>
            </xsl:for-each>

            <AddNewRow/>
            <!-- Check if updates with the same data  -->
            <xsl:variable name="isUpdatingWithTheSameData">
                <xsl:variable name="CurrentRow" select="$DutyStationAttributesCustomObjectsOpen[contains(wd:PTA_StartDate, $StartDate)]"/>
                <xsl:choose>
                    <xsl:when test="not($CurrentRow)">
                        <xsl:text>false</xsl:text>
                    </xsl:when>
                    <xsl:when test="
                            contains($CurrentRow/wd:PTA_StartDate, $StartDate) and
                            contains($CurrentRow/wd:PTA_OriginalDate, $OriginalDate) and
                            contains($CurrentRow/wd:PTA_EligibilityDate, $EligibilityDate) and
                            contains($CurrentRow/wd:PTA_Percentage, $Percentage)
                            ">
                        <xsl:text>true</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:text>false</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>

            <!-- Add new rows -->
            <xsl:if test="$Percentage != '0' and $isUpdatingWithTheSameData eq 'false'">

                <xsl:if test="$StartDate &lt; $OriginalDate">
                    <xsl:message select="
                        ssk:flexLog(
                        'warn',
                        (
                        'Start Date is less then Original Date'
                        , ''
                        , $DutyStationInfo
                        , $StartDate
                        , $OriginalDate
                        , $EligibilityDate
                        , $Percentage
                        ))"/>
                </xsl:if>

                <xsl:call-template name="Request">
                    <xsl:with-param name="Log_DutyStationID" select="$DutyStationAttributesID"/>
                    <xsl:with-param name="Log_DutyStationInfo" select="$DutyStationInfo"/>
                    <xsl:with-param name="StartDate" select="$StartDate"/>
                    <xsl:with-param name="OriginalDate" select="$OriginalDate"/>
                    <xsl:with-param name="EligibilityDate" select="$EligibilityDate"/>
                    <xsl:with-param name="Percentage" select="$Percentage"/>
                    <xsl:with-param name="ReferenceString" select="$CustomOrganizationReferenceString"/>
                </xsl:call-template>
            </xsl:if>
        </CustomObject>

    </xsl:template>


    <xsl:template name="Request">
        <xsl:param name="Log_DutyStationID"/>
        <xsl:param name="Log_DutyStationInfo"/>
        
        <xsl:param name="StartDate"/>
        <xsl:param name="OriginalDate"/>
        <xsl:param name="EligibilityDate"/>
        <xsl:param name="Percentage"/>
        <xsl:param name="EndDate"/>
        <xsl:param name="ReferenceString"/>

        <Request>
            <Log>
                <Log_DutyStationID>{$Log_DutyStationID}</Log_DutyStationID>
                <Log_DutyStationInfo>{$Log_DutyStationInfo}</Log_DutyStationInfo>
            </Log>
            
            <ptastartDate>{$StartDate => substring(1, 10)}</ptastartDate>
            <ptaOriginalDate>{$OriginalDate => substring(1, 10)}</ptaOriginalDate>
            <ptaEligibilityDate>{$EligibilityDate => substring(1, 10)}</ptaEligibilityDate>
            <ptaPercentage>{$Percentage}</ptaPercentage>
            <ptaendDate>{$EndDate => substring(1, 10)}</ptaendDate>
            <customOrganization>
                <id>{$ReferenceString}</id>
            </customOrganization>
        </Request>

    </xsl:template>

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
