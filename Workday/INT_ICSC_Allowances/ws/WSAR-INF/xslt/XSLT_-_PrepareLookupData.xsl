<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:ssk="urn:com.workday.custom.ssk.common"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube" xmlns:ctx="java:com.capeclear.mediation.MediationContext" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" version="3.0" expand-text="yes">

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

    <xsl:template match="Allowances">
        <LookupTableUpdates>
            <xsl:apply-templates/>
        </LookupTableUpdates>
    </xsl:template>

    <xsl:template match="Allowance">
        <xsl:apply-templates>
            <xsl:with-param name="EffectiveDate" select="EffectiveDate" tunnel="yes"/>
            <xsl:with-param name="DutyStationInfo" select="DutyStationInfo" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>

    <xsl:template match="node()[contains(name(), 'AllowanceMap')]">

        <xsl:variable name="AmountForMessageLog">

            <xsl:variable name="TMP_AmountForMessageLog">
                <xsl:for-each select="Amounts/*">{node-name() => concat(': ') => concat(node()) => concat(' ')}</xsl:for-each>
            </xsl:variable>

            <xsl:choose>
                <xsl:when test="count(Amounts/*) > 1">
                    <xsl:text>{$TMP_AmountForMessageLog => normalize-space()}</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>{Amounts/*/text()}</xsl:text>
                </xsl:otherwise>
            </xsl:choose>

        </xsl:variable>

        <xsl:apply-templates>
            <xsl:with-param name="Amounts" select="Amounts" tunnel="yes"/>
            <xsl:with-param name="AmountForMessageLog" select="$AmountForMessageLog" tunnel="yes"/>
            <xsl:with-param name="IncludeFilter" select="CombineIncludeFilter" tunnel="yes"/>
            <xsl:with-param name="ExcludeFilter" select="ExcludeFilter" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>

    <xsl:template match="node()[contains(name(), 'AllowanceMap')]/LookupTableRefIDs/ID">
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="Amounts" tunnel="yes"/>
        <xsl:param name="AmountForMessageLog" tunnel="yes"/>
        <xsl:param name="DutyStationInfo" tunnel="yes"/>
        <xsl:param name="IncludeFilter" tunnel="yes"/>
        <xsl:param name="ExcludeFilter" tunnel="yes"/>


        <Update>
            <LookupTableID>{.}</LookupTableID>
            <EffectiveDate>{$EffectiveDate}</EffectiveDate>
            <DutyStationInfo>{$DutyStationInfo}</DutyStationInfo>
            <IncludeFilter>{$IncludeFilter}</IncludeFilter>
            <ExcludeFilter>{$ExcludeFilter}</ExcludeFilter>
            <AmountForMessageLog>{$AmountForMessageLog}</AmountForMessageLog>

            <xsl:copy-of select="$Amounts"/>
        </Update>
    </xsl:template>

    <!-- #########  LOG MESSAGE  ######### -->
    <xsl:template match="LookupTableRefIDs[not(ID)]">
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="DutyStationInfo" tunnel="yes"/>
        <xsl:param name="AmountForMessageLog" tunnel="yes"/>
        <xsl:param name="IncludeFilter" tunnel="yes"/>
        <xsl:param name="ExcludeFilter" tunnel="yes"/>

        <xsl:choose>
            <xsl:when test="contains($IncludeFilter, 'DNU')">
                <xsl:message select="
                        ssk:flexLog(
                        'info',
                        (
                        'Lookup Table not found - DNU find in the Include Filter'
                        , ''
                        , $EffectiveDate
                        , $AmountForMessageLog
                        , $DutyStationInfo
                        , $IncludeFilter
                        , $ExcludeFilter
                        ))"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:message select="
                        ssk:flexLog(
                        'warn',
                        (
                        'Lookup Table not found'
                        , ''
                        , $EffectiveDate
                        , $AmountForMessageLog
                        , $DutyStationInfo
                        , $IncludeFilter
                        , $ExcludeFilter
                        ))"/>
            </xsl:otherwise>
        </xsl:choose>

    </xsl:template>

    <xsl:template match="Alpha3[. eq '']">
        <xsl:param name="EffectiveDate" tunnel="yes"/>
        <xsl:param name="DutyStationInfo" tunnel="yes"/>

        <xsl:message select="
                ssk:flexLog(
                'warn',
                (
                'WARNING: Duty Station not found in exception mapping table or Country not found in Country Summary table'
                , ''
                , $EffectiveDate
                , ''
                , $DutyStationInfo
                , ''
                , ''
                ))"/>

    </xsl:template>

</xsl:stylesheet>
