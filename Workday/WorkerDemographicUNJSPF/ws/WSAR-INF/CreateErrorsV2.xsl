<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:ws="urn:com.workday/workersync"
    xmlns:meta="metadata" xmlns:this="urn:this-stylesheet"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" exclude-result-prefixes="xs this xsi"
    version="3.0">

    <xsl:output indent="no"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory-copy" streamable="no" on-no-match="shallow-copy"/>

    <!--<xsl:param name="newline" select="'&#13;&#10;'"/>-->
    <xsl:param name="p.EntMoment"/>
    <xsl:param name="p.currentEffectiveDateTime"/>
    <xsl:param name="p.priorEffectiveDateTime"/>

    <xsl:template match="ws:Worker_Sync">
        <meta:Workers_Log>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
        </meta:Workers_Log>
    </xsl:template>


    <xsl:template match="ws:Worker" mode="in-memory">
        <xsl:param name="EmplID" select="ws:Summary/ws:Employee_ID"/>
        <xsl:param name="FirstName" select="ws:Personal/ws:Name_Data/ws:First_Name"/>
        <xsl:param name="LastName" select="ws:Personal/ws:Name_Data/ws:Last_Name"/>
        <xsl:param name="Gender" select="ws:Personal/ws:Gender"/>
        <xsl:param name="DoB" select="ws:Personal/ws:Birth_Date"/>
        <xsl:param name="Marital_Status" select="ws:Personal/ws:Marital_Status"/>
        <xsl:param name="Nationality" select="ws:Personal/ws:Nationality"/>

        <xsl:variable name="EmplType">
            <xsl:choose>
                <xsl:when test="contains(ws:Summary/ws:Name, '[C]')">
                    <xsl:text>Contingent_Worker_ID</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>Employee_ID</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>

        <!-- Validate Related Person first -->
        <xsl:variable name="RelMsgType">
            <xsl:choose>
                <xsl:when
                    test="(ws:Related_Person/ws:Name_Data/ws:First_Name = '' or not(ws:Related_Person/ws:Name_Data/ws:First_Name)) and ws:Related_Person/ws:Relationship/@ws:PriorValue = ''">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>

                <xsl:when
                    test="(ws:Related_Person/ws:Name_Data/ws:Last_Name = '' or not(ws:Related_Person/ws:Name_Data/ws:Last_Name)) and ws:Related_Person/ws:Relationship/@ws:PriorValue = ''">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>

                <xsl:when
                    test="(ws:Related_Person/ws:Gender = '' or not(ws:Related_Person/ws:Gender)) and ws:Related_Person/ws:Relationship/@ws:PriorValue = ''">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>

                <xsl:when
                    test="(ws:Related_Person/ws:Birth_Date = '' or not(ws:Related_Person/ws:Birth_Date)) and ws:Related_Person/ws:Relationship/@ws:PriorValue = ''">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>

                <xsl:when
                    test="((ws:Related_Person/ws:Relationship = '' or not(ws:Related_Person/ws:Relationship)) and ws:Related_Person/ws:Relationship/@ws:PriorValue = '') or ws:Related_Person/ws:Relationship = 'ex_spouse' or ws:Related_Person/ws:Relationship = 'Trustee'">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>

                <xsl:otherwise>
                    <xsl:text>INFO</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>

        <!-- Validate worker but set to ERROR if related person is error also -->
        <xsl:variable name="EmplMsgType">
            <xsl:choose>
                <xsl:when
                    test="ws:Personal/ws:Name_Data/ws:First_Name = '' or not(ws:Personal/ws:Name_Data/ws:First_Name)">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>
                <xsl:when
                    test="ws:Personal/ws:Name_Data/ws:Last_Name = '' or not(ws:Personal/ws:Name_Data/ws:Last_Name)">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>
                <xsl:when test="ws:Personal/ws:Gender = '' or not(ws:Personal/ws:Gender)">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>
                <xsl:when test="ws:Personal/ws:Birth_Date = '' or not(ws:Personal/ws:Birth_Date)">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>
                <xsl:when
                    test="ws:Personal/ws:Marital_Status = '' or not(ws:Personal/ws:Marital_Status)">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>
                <xsl:when test="ws:Personal/ws:Nationality = '' or not(ws:Personal/ws:Nationality)">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>

                <!-- Remove terminations that happened prior to the last time you ran the integration -->
                <xsl:when
                    test="ws:Status/ws:Terminated = 'true' and ws:Status/ws:Termination_Date &lt; $p.priorEffectiveDateTime">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>

                <xsl:when test="$RelMsgType = 'ERROR'">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>INFO</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>


        <!-- Validate worker but set to ERROR if related person is error also -->
        <xsl:variable name="ErrorMsg">
            <xsl:choose>
                <xsl:when
                    test="ws:Personal/ws:Name_Data/ws:First_Name = '' or not(ws:Personal/ws:Name_Data/ws:First_Name)">
                    <xsl:text>First name missing</xsl:text>
                </xsl:when>
                <xsl:when
                    test="ws:Personal/ws:Name_Data/ws:Last_Name = '' or not(ws:Personal/ws:Name_Data/ws:Last_Name)">
                    <xsl:text>Last name missing</xsl:text>
                </xsl:when>
                <xsl:when test="ws:Personal/ws:Gender = '' or not(ws:Personal/ws:Gender)">
                    <xsl:text>Gender missing</xsl:text>
                </xsl:when>
                <xsl:when test="ws:Personal/ws:Birth_Date = '' or not(ws:Personal/ws:Birth_Date)">
                    <xsl:text>Birth date missing</xsl:text>
                </xsl:when>
                <xsl:when
                    test="ws:Personal/ws:Marital_Status = '' or not(ws:Personal/ws:Marital_Status)">
                    <xsl:text>Marital status missing</xsl:text>
                </xsl:when>
                <xsl:when test="ws:Personal/ws:Nationality = '' or not(ws:Personal/ws:Nationality)">
                    <xsl:text>Nationality missing</xsl:text>
                </xsl:when>

                <!-- Terminations that show up in the CCW are based on entry moment so this transaction was entered AFTER last run of CCW. -->
                <!--<xsl:when test="ws:Status/ws:Terminated = 'true' and ws:Status/ws:Termination_Date &lt; $p.priorEffectiveDateTime">
                    <xsl:text>Employee terminated prior to from date</xsl:text>
                </xsl:when>-->

                <xsl:when test="$RelMsgType = 'ERROR'">
                    <xsl:text>ERROR</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>INFO</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>

        <meta:worker>
            <meta:MsgType>
                <xsl:value-of select="$EmplMsgType"/>
            </meta:MsgType>
            <xsl:if test="$EmplMsgType = 'INFO'">
                <meta:EmplType>
                    <xsl:value-of select="$EmplType"/>
                </meta:EmplType>
                <ws:Worker>
                    <xsl:apply-templates
                        select="ws:Summary | ws:Personal | ws:Status | ws:Position | ws:Contract"
                        mode="in-memory-copy"/>

                    <!-- Comp data does not appear on workers currently terminated so this is intended to get the last values that were populated (swapping between value and prior value) -->
                    <xsl:for-each select="
                            ws:Compensation[(ws:Additional_Information/ws:Category or ws:Additional_Information/ws:Category/@ws:PriorValue)
                            and (ws:Additional_Information/ws:Grade or ws:Additional_Information/ws:Grade/@ws:PriorValue)
                            and (ws:Additional_Information/ws:Step or ws:Additional_Information/ws:Step/@ws:PriorValue)]">
                        <xsl:sort select="ws:Effective_Date or ws:Effective_Date/@ws:PriorValue"
                            order="descending"/>
                        <xsl:if test="position() = 1">
                            <ws:Compensation>
                                <xsl:apply-templates select="*" mode="in-memory-copy"/>
                            </ws:Compensation>
                        </xsl:if>

                    </xsl:for-each>

                    <xsl:apply-templates select="ws:Related_Person | ws:Additional_Information"
                        mode="in-memory-copy"/>
                </ws:Worker>
            </xsl:if>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory">
                <xsl:with-param name="RelMsgType" select="$RelMsgType"/>
                <xsl:with-param name="EmplMsgType" select="$EmplMsgType"/>
            </xsl:apply-templates>
            <xsl:if test="$EmplMsgType = 'ERROR'">
                <meta:ErrorMsg>
                    <xsl:value-of select="$ErrorMsg"/>
                </meta:ErrorMsg>
            </xsl:if>
        </meta:worker>



    </xsl:template>

    <!-- Related Person information -->
    <xsl:template match="ws:Related_Person" mode="in-memory">
        <xsl:param name="RelMsgType"/>
        <xsl:param name="EmplMsgType"/>

        <meta:RelatedPerson>
            <meta:MsgType>
                <xsl:value-of select="$RelMsgType"/>
            </meta:MsgType>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
        </meta:RelatedPerson>

        <!-- <xsl:if test="$EmplMsgType = 'INFO'">
            <xsl:copy-of select="./copy-of()"/>
        </xsl:if>-->

    </xsl:template>

    <xsl:template match="
            ws:Employee_ID
            | ws:Personal/ws:Name_Data/ws:First_Name
            | ws:Personal/ws:Name_Data/ws:Last_Name
            | ws:Personal/ws:Gender
            | ws:Personal/ws:Birth_Date
            | ws:Personal/ws:Marital_Status
            | ws:Personal/ws:Nationality
            | ws:Name_Data/ws:First_Name
            | ws:Name_Data/ws:Last_Name
            | ws:Gender
            | ws:Birth_Date
            | ws:Relationship" mode="in-memory">
        <xsl:element name="meta:{(local-name())}">
            <xsl:value-of select="."/>
        </xsl:element>
    </xsl:template>

    <xsl:template match="ws:Effective_Date | ws:Category | ws:Grade | ws:Step" mode="in-memory-copy">
        <xsl:element name="ws:{local-name()}">
            <xsl:value-of select="this:ValueOrPrior(., ./@ws:PriorValue)"/>
        </xsl:element>
    </xsl:template>

    <!-- 
        Takes the value or prior value if it's empty. For the case of terminations.
    -->
    <xsl:function name="this:ValueOrPrior" as="xs:string?">
        <xsl:param name="ElementValue" as="xs:string?"/>
        <xsl:param name="PriorValue" as="xs:string?"/>

        <xsl:choose>
            <xsl:when test="($ElementValue != '' and $ElementValue != '0')">
                <xsl:sequence select="$ElementValue"/>
            </xsl:when>
            <xsl:when test="($PriorValue != '' and $PriorValue != '0')">
                <xsl:sequence select="$PriorValue"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:sequence select="'.'"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>

</xsl:stylesheet>
