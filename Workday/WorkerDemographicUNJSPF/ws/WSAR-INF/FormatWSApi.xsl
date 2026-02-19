<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:ws="urn:com.workday/workersync" xmlns:meta="metadata"
    xmlns:hr="http://datacollection.unjspf.org/hr-common-orcl-1.0"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:ds1="DutyStations" xmlns:this="urn:this"
    exclude-result-prefixes="xs this tv is ws wd meta ds1" version="3.0">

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

    <!--<xsl:param name="ia.PensionNbrIDType"/>-->

    <xsl:template match="Aggregated">
        <Agg>
            <!-- Loop through xmls -->
            <xsl:iterate select="*">
                <xsl:param name="Dependents" as="element()?"/>
                <!--
                <xsl:param name="AllDutyStations" as="element()?"/>-->

                <xsl:choose>

                    <!-- Processing get worker response putting dependents into variable-->
                    <xsl:when test="self::Response_Data">
                        <xsl:next-iteration>
                            <xsl:with-param name="Dependents">
                                <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>

                    <!-- Duty Stations have been moved to an integration map as the external text values are no unique -->
                    <!-- Processing Duty Stations into variable-->
                    <!--<xsl:when test="self::ds1:DutyStations">
                        <xsl:next-iteration>
                            <xsl:with-param name="AllDutyStations">
                                <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy"/>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>-->

                    <!-- Processing CCW response with dependents variable -->
                    <xsl:when test="self::meta:Workers_Log">

                        <hr:Payload>
                            <!--<xsl:copy-of select="$AllDutyStations"/>-->
                            <hr:payloadHeader>
                                <hr:orgReportingCode>
                                    <xsl:value-of
                                        select="is:getIntegrationMapValue('Company for Reporting Code', 'Organization_Reference_ID', $p.Company, false())"
                                    />
                                </hr:orgReportingCode>
                                <hr:dataMarshalled>
                                    <xsl:value-of select="$FormattedEntDatetime"/>
                                </hr:dataMarshalled>
                                <hr:reportingOrgHeaderReferenceNum>
                                    <xsl:value-of select="$p.BatchID"/>
                                </hr:reportingOrgHeaderReferenceNum>
                            </hr:payloadHeader>

                        <xsl:apply-templates select="*/copy-of()" mode="in-memory">
                            <xsl:with-param name="Dependents" select="$Dependents"/>
                            <!--<xsl:with-param name="AllDutyStations" select="$AllDutyStations"/>-->
                            <!--<xsl:with-param name="PensionNbrIDType" select="$ia.PensionNbrIDType"/>-->
                        </xsl:apply-templates>
                        </hr:Payload>
                    </xsl:when>

                </xsl:choose>

            </xsl:iterate>
        </Agg>
    </xsl:template>

    <!-- Saving Response Data in variable -->
    <xsl:template match="wd:Response_Data" mode="in-memory">
        <wd:Response_Data>
            <xsl:apply-templates select="wd:Worker/copy-of()" mode="in-memory"/>
        </wd:Response_Data>
    </xsl:template>

    <!-- Worker Header for variable -->
    <xsl:template match="wd:Worker" mode="in-memory">
        <wd:Worker>
            <xsl:apply-templates select="wd:Worker_Data/copy-of()" mode="in-memory"/>
        </wd:Worker>
    </xsl:template>

    <!-- Saving Response Data in variable -->
    <!--<xsl:template match="ds1:DutyStations" mode="in-memory-copy">
        <ds1:DutyStations>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy"/>
        </ds1:DutyStations>
    </xsl:template>-->

    <!-- Worker EmplID for variable -->
    <xsl:template match="wd:Worker_Data" mode="in-memory">
        <wd:EmplID>
            <xsl:value-of select="wd:Worker_ID"/>
        </wd:EmplID>

        <xsl:apply-templates select="wd:Related_Person_Data/copy-of()" mode="in-memory"/>

    </xsl:template>

    <!-- Related Person Data for variable -->
    <xsl:template match="wd:Related_Person_Data" mode="in-memory">
        <wd:Related_Person_Data>
            <xsl:apply-templates select="wd:Related_Person/copy-of()" mode="in-memory"/>
        </wd:Related_Person_Data>
    </xsl:template>

    <!-- Related Person for variable -->
    <xsl:template match="wd:Related_Person" mode="in-memory">
        <wd:Related_Person>
            <wd:FirstName>
                <xsl:value-of
                    select="wd:Personal_Data/wd:Name_Data/wd:Preferred_Name_Data/wd:Name_Detail_Data/wd:First_Name"
                />
            </wd:FirstName>
            <wd:LastName>
                <xsl:value-of
                    select="wd:Personal_Data/wd:Name_Data/wd:Preferred_Name_Data/wd:Name_Detail_Data/wd:Last_Name"
                />
            </wd:LastName>
            <wd:DoB>
                <xsl:value-of select="wd:Personal_Data/wd:Personal_Information_Data/wd:Birth_Date"/>
            </wd:DoB>
            <wd:DependentID>
                <xsl:value-of select="wd:Dependent/wd:Dependent_Data/wd:Dependent_ID"/>
            </wd:DependentID>
        </wd:Related_Person>
    </xsl:template>

    <!-- Creating Payload -->
    <xsl:template match="meta:worker" mode="in-memory">
        <xsl:param name="Dependents"/>
        <!--<xsl:param name="AllDutyStations"/>-->
        <xsl:param name="EmplID" select="meta:Employee_ID"/>
        <!--<xsl:param name="PensionNbrIDType"/>-->

        <xsl:param name="DependentForWorker"
            select="$Dependents/wd:Response_Data/wd:Worker[wd:EmplID = $EmplID]"/>

        <!--<DS>
            <xsl:copy-of select="$AllDutyStations"/>
        </DS>-->

        <xsl:apply-templates select="*/copy-of()" mode="in-memory">
            <xsl:with-param name="DependentForWorker" select="$DependentForWorker"/>
            <!--<xsl:with-param name="AllDutyStations" select="$AllDutyStations"/-->
            <!--<xsl:with-param name="PensionNbrIDType" select="$PensionNbrIDType"/>-->
        </xsl:apply-templates>
    </xsl:template>

    <!-- Creating Payload -->
    <xsl:template match="ws:Worker" mode="in-memory">
        <xsl:param name="DependentForWorker"/>
        <!--<xsl:param name="AllDutyStations"/>-->
        <!--<xsl:param name="PensionNbrIDType"/>-->

        <xsl:param name="OrgID"
            select="ws:Position/ws:Organization_Data[ws:Organization_Type = 'Company' and ws:Organization_Subtype = 'Company']/ws:Organization"/>

        <xsl:param name="LangAllowNbr">
            <xsl:choose>
                <xsl:when
                    test="ws:Compensation/ws:Allowance_Plan_Assignments/ws:Additional_Information/ws:Language_Number">
                    <xsl:value-of
                        select="max(ws:Compensation/ws:Allowance_Plan_Assignments/ws:Additional_Information/ws:Language_Number)"
                    />
                </xsl:when>
                <xsl:otherwise>0</xsl:otherwise>
            </xsl:choose>
        </xsl:param>

        <!-- No longer stored in "Other IDs". It is now stored as a custom object (and therefore must have latest value) -->
        <!--<xsl:param name="PensionNbr"
            select="ws:Identification_Data[ws:ID_Type = $PensionNbrIDType]/ws:ID"/>-->

        <!--<xsl:copy-of select="$Dependents"/>-->
        <!--<xsl:copy-of select="$DependentForWorker"/>-->
        <!--<xsl:copy-of select="*"/>-->

        <!--<DS>
            <xsl:copy-of select="$AllDutyStations"/>
        </DS>-->
        <xsl:variable name="ActionElementName">
            <xsl:choose>
                <xsl:when test="ws:Status/ws:Staffing_Event = 'HIR'">
                    <xsl:text>insertNewStaffMember</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>updateExistingStaffMember</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>

        <xsl:variable name="DSStartDate"
            select="ws:Additional_Information/ws:Duty_Station_Start_Date"/>
        
        <xsl:variable name="DSCountry"
            select="ws:Position/ws:Organization_Data[ws:Organization_Type='Duty_Station']/ws:Additional_Information/ws:Duty_Station_Org_Country"/>
        
        <!--This additional information is not present in the current version.
            <xsl:variable name="DSCountry"
            select="this:ValueOrPrior(ws:Additional_Information/ws:Duty_Station_Country, ws:Additional_Information/ws:Duty_Station_Country/@ws:PriorValue)"/>-->

            <xsl:element name="hr:{$ActionElementName}">
                <hr:staffMemberHeader>
                    <hr:orgStaffId>
                        <!-- This may have to change based on employee Id prefixes -->
                        <xsl:value-of select="substring(ws:Summary/ws:Employee_ID, 2)"/>
                    </hr:orgStaffId>

                    <!--<IDType>
                        <xsl:value-of select="$ia.PensionNbrIDType"/>
                    </IDType>-->

                    <!-- Secured value -->
                    <xsl:if test="ws:Additional_Information/ws:Pension_Number">
                        <hr:pensionNumber>
                            <xsl:value-of select="ws:Additional_Information/ws:Pension_Number"/>
                        </hr:pensionNumber>
                    </xsl:if>

                    <xsl:if test="ws:Additional_Information/ws:Pension_UID">
                        <hr:unjspfUniqueID>
                            <xsl:value-of select="ws:Additional_Information/ws:Pension_UID"/>
                        </hr:unjspfUniqueID>
                    </xsl:if>

                    <!-- Name_Data showing up twice. Maybe SUV data errors -->
                    <xsl:apply-templates select="
                            ws:Personal/ws:Name_Data[1]/ws:First_Name |
                            ws:Personal/ws:Name_Data[1]/ws:Last_Name |
                            ws:Personal/ws:Birth_Date" mode="in-memory"/>
                    <hr:entryToFundDate>
                        <xsl:value-of
                            select="format-date(xs:date(ws:Additional_Information/ws:Entry_To_Fund_Date), '[Y0001]-[M01]-[D01]')"
                        />
                    </hr:entryToFundDate>

                </hr:staffMemberHeader>

                <hr:staffMember lastUpdated="{$FormattedEntDatetime}">

                    <!-- Nationality needs to come before marital status -->
                    <xsl:apply-templates select="
                            ws:Personal/ws:Name_Data[1]/ws:First_Name |
                            ws:Personal/ws:Name_Data[1]/ws:Last_Name |
                            ws:Personal/ws:Birth_Date" mode="in-memory"/>

                    <!-- Order is important -->
                    <xsl:apply-templates select="ws:Personal/ws:Nationality" mode="in-memory"/>
                    <xsl:apply-templates select="ws:Personal/ws:Country_of_Birth" mode="in-memory"/>
                    <xsl:apply-templates select="ws:Personal/ws:Gender" mode="in-memory"/>
                    <xsl:apply-templates select="ws:Additional_Information/ws:Marital_Status"
                        mode="in-memory"/>

                </hr:staffMember>

                <hr:languageAllowance lastUpdated="{$FormattedEntDatetime}">
                    <hr:effectiveDate>
                        <xsl:value-of select="ws:Compensation/ws:Effective_Date"/>
                    </hr:effectiveDate>
                    <hr:number>
                        <xsl:value-of select="$LangAllowNbr"/>
                    </hr:number>
                </hr:languageAllowance>

                <xsl:variable name="LastDate"
                    select="max(xs:date(ws:Position[ws:Operation = 'ADD']/ws:Effective_Date))"/>
                <xsl:variable name="FTE"
                    select="ws:Position[ws:Effective_Date = $LastDate and (ws:Operation = 'ADD' or ws:Operation = 'NONE')][1]/ws:Full_Time_Equivalent_Percentage"/>

                <hr:parttime lastUpdated="{$FormattedEntDatetime}">
                    <hr:effectiveDate>
                        <xsl:choose>
                            <xsl:when test="string($LastDate) != ''">
                                <xsl:value-of select="$LastDate"/>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:value-of
                                    select="format-date(xs:date($FormattedEntDatetime), '[Y0001]-[M01]-[D01]')"
                                />
                            </xsl:otherwise>
                        </xsl:choose>
                        
                    </hr:effectiveDate>
                    <hr:parttimePercentage>
                        <xsl:value-of select="xs:decimal($FTE) div 100"/>
                    </hr:parttimePercentage>
                </hr:parttime>

                <!-- Duty Stations -->
                <xsl:apply-templates
                    select="ws:Position/ws:Organization_Data[ws:Organization_Type = 'Duty_Station' and ws:Organization_Subtype = 'Duty_Station']/copy-of()"
                    mode="in-memory">
                    <xsl:with-param name="DSStartDate" select="$DSStartDate"/>
                    <xsl:with-param name="DSCountry" select="$DSCountry"/>
                    <!--<xsl:with-param name="AllDutyStations" select="$AllDutyStations"/>-->
                </xsl:apply-templates>

                <!-- Salary -->
                <hr:salary lastUpdated="{$FormattedEntDatetime}">
                    <hr:effectiveDate>
                        <xsl:value-of select="ws:Compensation/ws:Effective_Date"/>
                    </hr:effectiveDate>
                    <hr:category>
                        <xsl:value-of
                            select="this:ValueOrPrior(ws:Compensation/ws:Additional_Information/ws:Category, ws:Compensation/ws:Additional_Information/ws:Category/@ws:PriorValue)"
                        />
                    </hr:category>
                    <hr:grade>
                        <xsl:value-of
                            select="this:ValueOrPrior(ws:Compensation/ws:Additional_Information/ws:Grade, ws:Compensation/ws:Additional_Information/ws:Grade/@ws:PriorValue)"
                        />
                    </hr:grade>
                    <hr:step>
                        <xsl:value-of
                            select="this:ValueOrPrior(ws:Compensation/ws:Additional_Information/ws:Step, ws:Compensation/ws:Additional_Information/ws:Step/@ws:PriorValue)"
                        />
                    </hr:step>
                </hr:salary>

                <!-- Related Persons -->
                <!--<xsl:apply-templates select="ws:Worker/ws:Related_Person/copy-of()" mode="in-memory"/>-->

                <!-- Contract -->
                <xsl:apply-templates select="ws:Contract[ws:Contract_Status = 'Active']/copy-of()"
                    mode="in-memory"/>
                
                <!-- Separation -->
                <xsl:apply-templates select="ws:Status[ws:Terminated='true']/copy-of()" mode="in-memory"/>

                <!-- Related Persons(Children come first) -->
                <xsl:apply-templates
                    select="ws:Related_Person[ws:Relationship != 'Child']/copy-of()"
                    mode="in-memory">
                    <xsl:with-param name="DependentForWorker" select="$DependentForWorker"/>
                </xsl:apply-templates>

                <xsl:apply-templates select="ws:Related_Person[ws:Relationship = 'Child']/copy-of()"
                    mode="in-memory">
                    <xsl:with-param name="DependentForWorker" select="$DependentForWorker"/>
                </xsl:apply-templates>

                <xsl:apply-templates select="
                        ws:Leave_of_Absence[ws:Operation != 'NONE' and
                        ((contains(normalize-space($ia.LeaveTypes), ws:Leave_of_Absence_Type/@ws:PriorValue) and
                        ws:Leave_of_Absence_Type/@ws:PriorValue != '') or contains(normalize-space($ia.LeaveTypes), ws:Leave_of_Absence_Type))]"
                    mode="in-memory"/>

                <xsl:apply-templates select="
                        ws:Personal/ws:Address_Data[ws:Address_Type != ''] |
                        ws:Personal/ws:Phone_Data |
                        ws:Personal/ws:Email_Data" mode="in-memory"/>

            </xsl:element>

    </xsl:template>

    <!-- Contracts -->
    <xsl:template match="ws:Contract" mode="in-memory">
        <hr:contract lastUpdated="{$FormattedEntDatetime}">
            <hr:startDate>
                <xsl:value-of select="ws:Start_Date"/>
            </hr:startDate>
            <hr:endDate>
                <xsl:value-of select="ws:End_Date"/>
            </hr:endDate>
            <hr:reappointIndicator>
                <xsl:value-of select="'UNKNOWN'"/>
            </hr:reappointIndicator>
        </hr:contract>
    </xsl:template>

    <!-- Separation -->
    <xsl:template match="ws:Status" mode="in-memory">
        
        <xsl:param name="Reason" select="ws:Primary_Termination_Reason"/>
        
        <hr:separation lastUpdated="{$FormattedEntDatetime}">
            <hr:effectiveDate>
                <xsl:value-of select="ws:Staffing_Event_Date"/>
            </hr:effectiveDate>
            <hr:reason>
                <xsl:value-of
                    select="is:getIntegrationMapValue('Termination Reasons', 'Termination_Subcategory_ID', $Reason, false())"
                />
            </hr:reason>
            <!-- <hr:deathDate/> -->
        </hr:separation>
    </xsl:template>

    <!-- Duty Stations -->
    <xsl:template match="ws:Organization_Data" mode="in-memory">
        <xsl:param name="DSStartDate"/>
        <xsl:param name="DSCountry"/>
        <!--<xsl:param name="AllDutyStations"/>-->
        <xsl:param name="WSRefID" select="ws:Organization"/>

        <!-- Duty Station -->
        <hr:dutyStation lastUpdated="{$FormattedEntDatetime}">
            <hr:effectiveDate>
                <xsl:value-of select="$DSStartDate"/>
            </hr:effectiveDate>
            <hr:dutyStationCode>
                <xsl:value-of
                    select="is:getIntegrationMapValue('UN Duty Station Code', 'Organization_Reference_ID', $WSRefID, false())"
                />
            </hr:dutyStationCode>
            <hr:dutyStationCountry>
                <xsl:value-of select="$DSCountry"/>
            </hr:dutyStationCountry>
        </hr:dutyStation>
    </xsl:template>

    <xsl:template match="ws:Related_Person[ws:Relationship = 'Spouse' or 
        ws:Relationship = 'Domestic_Partner' or 
        ws:Relationship = 'Spouse/Domestic Partner - No Benefits or Comp' or 
        ws:Relationship = 'Sibling' or 
        ws:Relationship = 'Parent' or 
        ws:Relationship = 'Child' or 
        ws:Relationship = 'Child - No Benefits or Comp' or 
        ws:Relationship = 'Stepchild' or 
        ws:Relationship = 'Domestic_Partner_Child' or 
        ws:Relationship = 'Grandchild']" mode="in-memory">
        
        <xsl:param name="DependentForWorker"/>
        <xsl:param name="FirstName" select="ws:Name_Data/ws:First_Name"/>
        <xsl:param name="LastName" select="ws:Name_Data/ws:Last_Name"/>
        <xsl:param name="DoB" select="ws:Birth_Date"/>

        <xsl:param name="Dependent"
            select="$DependentForWorker/wd:Related_Person_Data/wd:Related_Person[wd:FirstName = $FirstName and wd:LastName = $LastName and wd:DoB = $DoB]"/>

        <xsl:param name="DependentID" select="$Dependent/wd:DependentID"/>

        <!-- All Dependents -->
        <xsl:element name="hr:{this:DependentElementName(ws:Relationship)}">
            <xsl:attribute name="lastUpdated">
                <xsl:value-of select="$FormattedEntDatetime"/>
            </xsl:attribute>
            <xsl:element name="hr:{this:DependentID(ws:Relationship)}">
                <xsl:value-of select="substring($DependentID, 2)"/>
            </xsl:element>

            <xsl:apply-templates select="ws:Name_Data[1]/ws:Last_Name" mode="in-memory"/>
            <xsl:apply-templates select="
                    ws:Name_Data[1]/ws:First_Name |
                    ws:Birth_Date" mode="in-memory"/>

            <!-- Order is important -->
            <!--<xsl:apply-templates select="ws:Personal/ws:Nationality" mode="in-memory"/>
            <xsl:apply-templates select="ws:Personal/ws:Country_of_Birth" mode="in-memory"/>-->
            <xsl:apply-templates select="ws:Gender" mode="in-memory"/>

            <xsl:choose>
                <xsl:when
                    test="ws:Relationship = 'Spouse' or ws:Relationship = 'Domestic_Partner' or ws:Relationship = 'Spouse/Domestic Partner - No Benefits or Comp'">
                    <hr:relationship>
                        <xsl:value-of select="'Spouse'"/>
                    </hr:relationship>
                </xsl:when>
                <xsl:when test="ws:Relationship = 'Sibling'">
                    <hr:relationship>
                        <xsl:value-of select="'Sibling'"/>
                    </hr:relationship>
                </xsl:when>
                <xsl:when test="ws:Relationship = 'Parent'">
                    <hr:relationship>
                        <xsl:value-of select="'Parent'"/>
                    </hr:relationship>
                </xsl:when>
            </xsl:choose>

            <!--<xsl:variable name="NationalityVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Dependent/wd:Dependent_Data/wd:Country_of_Nationality_Reference/wd:ID[@wd:type = 'ISO_3166-1_Alpha-3_Code']"/>
            <xsl:if test="$NationalityVar != ''">
                <hr:nationality>
                    <xsl:value-of select="$NationalityVar"/>
                </hr:nationality>
            </xsl:if>-->

            <xsl:choose>
                <xsl:when
                    test="contains(ws:Relationship, 'spouse') or contains(ws:Relationship, 'Spouse/Domestic Partner - No Benefits or Comp')">
                    <hr:marriageDate>
                        <xsl:value-of select="../ws:Additional_Information/ws:maritalStatusDate"/>
                    </hr:marriageDate>
                </xsl:when>
                <xsl:when test="contains(ws:Relationship, 'ex_spouse')">
                    <hr:divorceDate>
                        <xsl:value-of select="../ws:Additional_Information/ws:maritalStatusDate"/>
                    </hr:divorceDate>
                </xsl:when>
            </xsl:choose>

            <!--<xsl:variable name="DeathDateVar" select="$Dependents/env:Envelope/env:Body/wd:Get_Workers_Response/wd:Response_Data/wd:Worker/wd:Worker_Data/wd:Related_Person_Data/wd:Related_Person/wd:Person_Reference[wd:ID = $depID]/../wd:Personal_Data/wd:Date_of_Death"/>
            <xsl:if test="$DeathDateVar != ''">
                <hr:deathDate>
                    <xsl:value-of select="$DeathDateVar"/>
                </hr:deathDate>
            </xsl:if>-->

        </xsl:element>

    </xsl:template>

    <!-- Phone specific data -->
    <xsl:template match="ws:Phone_Data" mode="in-memory">

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:apply-templates select="ws:Phone_Type/copy-of()" mode="in-memory"/>
            <hr:phoneNumber>
                <xsl:value-of
                    select="concat(ws:International_Phone_Code, ws:Phone_Area_Code, ws:Phone_Number)"
                />
            </hr:phoneNumber>
        </xsl:element>
    </xsl:template>

    <!-- Elements that need renaming and apply templates within -->
    <xsl:template match="ws:Email_Data" mode="in-memory">

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
        </xsl:element>
    </xsl:template>

    <!-- Current Leave Values -->
    <xsl:template
        match="ws:Leave_of_Absence[contains(normalize-space($ia.LeaveTypes), ws:Leave_of_Absence_Type)]"
        mode="in-memory">

        <!-- Current Values (Note operation is already taken into account at the apply templates) -->
        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:attribute name="delete">
                <xsl:value-of select="'false'"/>
            </xsl:attribute>
            <xsl:attribute name="lastUpdated">
                <xsl:value-of select="$FormattedEntDatetime"/>
            </xsl:attribute>

            <xsl:apply-templates select="
                    ws:Leave_Start_Date/copy-of() |
                    ws:Leave_End_Date/copy-of()" mode="in-memory">
                <xsl:with-param name="UsePriorValues" select="false()"/>
            </xsl:apply-templates>
        </xsl:element>

    </xsl:template>

    <!-- Prior Leave Values -->
    <xsl:template
        match="ws:Leave_of_Absence[contains(normalize-space($ia.LeaveTypes), ws:Leave_of_Absence_Type/@ws:PriorValue) and ws:Leave_of_Absence_Type/@ws:PriorValue != '']"
        mode="in-memory">
        <xsl:param name="PriorVal" select="ws:Leave_Start_Date/@ws:PriorValue"/>

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:attribute name="delete">
                <xsl:value-of select="'true'"/>
            </xsl:attribute>
            <xsl:attribute name="lastUpdated">
                <xsl:value-of select="$FormattedEntDatetime"/>
            </xsl:attribute>

            <!--<LeaveTypes>
                <xsl:value-of select="normalize-space($ia.LeaveTypes)"/>
            </LeaveTypes>
            <LeaveTypeSearch>
                <xsl:value-of select="ws:Leave_of_Absence_Type/@ws:PriorValue"/>
            </LeaveTypeSearch>
            <LeaveTypeSearch>
                <xsl:value-of select="ws:Leave_of_Absence_Type"/>
            </LeaveTypeSearch>-->
            <xsl:apply-templates select="
                    ws:Leave_Start_Date/copy-of() |
                    ws:Leave_End_Date/copy-of()" mode="in-memory">
                <xsl:with-param name="UsePriorValues" select="true()"/>
            </xsl:apply-templates>
        </xsl:element>

    </xsl:template>


    <xsl:template match="
            ws:Leave_Start_Date |
            ws:Leave_End_Date" mode="in-memory">
        <xsl:param name="UsePriorValues"/>

        <xsl:choose>
            <xsl:when test="$UsePriorValues">
                <xsl:element name="hr:{this:getElementName(local-name())}">
                    <xsl:value-of select="@ws:PriorValue"/>
                </xsl:element>
            </xsl:when>
            <xsl:otherwise>
                <xsl:element name="hr:{this:getElementName(local-name())}">
                    <xsl:value-of select="."/>
                </xsl:element>
            </xsl:otherwise>
        </xsl:choose>

    </xsl:template>
    <!-- 
        This variable contains a mapping from input element name to output element name.  We can use this
        to provide common template handling of reference or value types without needing to produce a
        separate template for each.  Note that only element names that are different are necessary here.
    -->

    <xsl:variable name="ReplacementGroupElementMap" as="map(xs:string,xs:string)" select="
            map {
                'orgStaffId': 'orgStaffId',
                'First_Name': 'firstName',
                'Middle_Name': 'middleName',
                'Last_Name': 'lastName',
                'Birth_Date': 'birthDate',
                'Nationality': 'nationality',
                'Country_of_Birth': 'countryOfBirth',
                'Gender': 'gender',
                'Marital_Status': 'maritalStatus',
                'Related_Person_ID': 'orgDependentId',
                'Address_Data': 'address',
                'Address_Type': 'type',
                'Address_Line_Data': 'line',
                'Municipality': 'city',
                'State': 'state',
                'Postal_Code': 'postalCode',
                'Country': 'countryCodeIso',
                'Phone_Data': 'phone',
                'Phone_Type': 'type',
                'Email_Data': 'email',
                'Email_Type': 'type',
                'Email_Address': 'emailAddress',
                'Leave_of_Absence': 'leaveWithoutPay',
                'Leave_Start_Date': 'startDate',
                'Leave_End_Date': 'endDate'
            }"/>


    <!-- Uses value -->
    <xsl:template match="
            ws:Nationality |
            ws:Country_of_Birth |
            ws:Related_Person_ID |
            ws:Gender |
            ws:Municipality |
            ws:State |
            ws:Postal_Code |
            ws:Country |
            ws:Email_Address |
            ws:Marital_Status" mode="in-memory">

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:value-of select="."/>
        </xsl:element>

    </xsl:template>

    <!-- Elements that need renaming and apply templates within -->
    <xsl:template match="
            ws:Address_Data" mode="in-memory">

        <xsl:element name="hr:{this:getElementName(local-name())}">

            <xsl:apply-templates select="ws:Address_Type" mode="in-memory"/>

            <!-- CCW output doesn't sort them -->
            <xsl:apply-templates select="ws:Address_Line_Data/copy-of()" mode="in-memory">
                <xsl:sort select="@ws:Type"/>
            </xsl:apply-templates>

            <xsl:apply-templates
                select="*[local-name() != 'Address_Type' and local-name() != 'Address_Line_Data']"
                mode="in-memory"/>
        </xsl:element>
    </xsl:template>

    <!-- Address Line Data -->
    <xsl:template match="
            ws:Address_Line_Data" mode="in-memory">

        <xsl:param name="LineNbr" select="substring(@ws:Type, 14)"/>

        <xsl:element name="hr:{concat(this:getElementName(local-name()),$LineNbr)}">
            <xsl:value-of select="."/>
        </xsl:element>

    </xsl:template>


    <!-- Translate address Type -->
    <xsl:template match="
            ws:Address_Type" mode="in-memory">

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:value-of select="this:translateAddressType(.)"/>
        </xsl:element>

    </xsl:template>

    <!-- Translate phone Type -->
    <xsl:template match="
            ws:Phone_Type" mode="in-memory">

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:value-of select="this:translatePhoneType(.)"/>
        </xsl:element>

    </xsl:template>

    <!-- Translate phone Type -->
    <xsl:template match="
            ws:Email_Type" mode="in-memory">

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:value-of select="this:translateEmailType(.)"/>
        </xsl:element>

    </xsl:template>

    <!-- Uses PriorValue if Current value is empty -->
    <xsl:template match="
            ws:pensionNumber |
            ws:unjspfUniqueID" mode="in-memory">

        <xsl:variable name="v.Value">
            <xsl:choose>
                <xsl:when test=". != ''">
                    <xsl:value-of select="."/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="./@ws:PriorValue"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:value-of select="$v.Value"/>
        </xsl:element>

    </xsl:template>

    <!-- Uses PriorValue if it is NOT a hire -->
    <xsl:template match="
            ws:orgStaffId |
            ws:Birth_Date |
            ws:First_Name |
            ws:Last_Name" mode="in-memory">

        <xsl:param name="StaffingEvent"/>

        <xsl:variable name="v.Value">
            <xsl:choose>
                <xsl:when test="./@ws:PriorValue != '' and $StaffingEvent != 'HIR'">
                    <xsl:value-of select="./@ws:PriorValue"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="."/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>

        <xsl:element name="hr:{this:getElementName(local-name())}">
            <xsl:value-of select="$v.Value"/>
        </xsl:element>

    </xsl:template>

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

    <!-- 
        Takes the value or prior value if it's empty. For the case of terminations.
    -->
    <xsl:function name="this:ValueOrPrior" as="xs:string">
        <xsl:param name="ElementValue" as="xs:string"/>
        <xsl:param name="PriorValue" as="xs:string"/>

        <xsl:choose>
            <xsl:when test="$ElementValue != ''">
                <xsl:sequence select="$ElementValue"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:sequence select="$PriorValue"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

    <xsl:function name="this:DependentElementName" as="xs:string">
        <xsl:param name="Relationship" as="xs:string"/>

        <xsl:choose>
            <xsl:when test="
                    $Relationship = 'Spouse'
                    or $Relationship = 'Domestic_Partner'
                    or $Relationship = 'Spouse/Domestic Partner - No Benefits or Comp'
                    or $Relationship = 'Sibling'
                    or $Relationship = 'Parent'">
                <xsl:sequence select="'dependent'"/>
            </xsl:when>
            <xsl:when test="
                    $Relationship = 'Child'
                    or $Relationship = 'Child - No Benefits or Comp'
                    or $Relationship = 'Stepchild'
                    or $Relationship = 'Domestic_Partner_Child'
                    or $Relationship = 'Grandchild'">
                <xsl:sequence select="'child'"/>
            </xsl:when>
        </xsl:choose>

    </xsl:function>

    <xsl:function name="this:DependentID" as="xs:string">
        <xsl:param name="Relationship" as="xs:string"/>

        <xsl:choose>
            <xsl:when test="
                    $Relationship = 'Spouse'
                    or $Relationship = 'Domestic_Partner'
                    or $Relationship = 'Spouse/Domestic Partner - No Benefits or Comp'
                    or $Relationship = 'Sibling'
                    or $Relationship = 'Parent'">
                <xsl:sequence select="'orgDependentId'"/>
            </xsl:when>
            <xsl:when test="
                    $Relationship = 'Child'
                    or $Relationship = 'Child - No Benefits or Comp'
                    or $Relationship = 'Stepchild'
                    or $Relationship = 'Domestic_Partner_Child'
                    or $Relationship = 'Grandchild'">
                <xsl:sequence select="'orgChildId'"/>
            </xsl:when>
        </xsl:choose>

    </xsl:function>

    <xsl:function name="this:DeleteBool">
        <xsl:param name="inString"/>
        <xsl:choose>
            <xsl:when test="$inString = 'REMOVE'">
                <xsl:value-of select="'true'"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="'false'"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

    <xsl:function name="this:translatePhoneType">
        <xsl:param name="inString"/>
        <xsl:choose>
            <xsl:when test="$inString = 'HOME'">
                <xsl:value-of select="'Home'"/>
            </xsl:when>
            <xsl:when test="$inString = 'WORK'">
                <xsl:value-of select="'Office'"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="'Home'"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

    <xsl:function name="this:translateEmailType">
        <xsl:param name="inString"/>
        <xsl:choose>
            <xsl:when test="$inString = 'HOME'">
                <xsl:value-of select="'Private'"/>
            </xsl:when>
            <xsl:when test="$inString = 'WORK'">
                <xsl:value-of select="'Work'"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="'Private'"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

    <xsl:function name="this:translateAddressType">
        <xsl:param name="inString"/>
        <xsl:choose>
            <xsl:when test="$inString = 'HOME'">
                <xsl:value-of select="'Home'"/>
            </xsl:when>
            <xsl:when test="$inString = 'WORK'">
                <xsl:value-of select="'Work'"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="'Home'"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

</xsl:stylesheet>
