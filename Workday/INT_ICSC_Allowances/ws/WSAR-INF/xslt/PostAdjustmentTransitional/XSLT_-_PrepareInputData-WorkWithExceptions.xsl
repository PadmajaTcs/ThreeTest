<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:ssk="urn:com.workday.custom.ssk.common"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube" xmlns:ctx="java:com.capeclear.mediation.MediationContext" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" version="3.0" expand-text="yes">
    
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(), 'sskXsltLibFlexLogMessages')" static="yes"/>
    
<!--            <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/H:/Studio/Default/INT_ICSC_Allowances/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>-->
    
    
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
    <xsl:mode name="AddMessageLog" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="ExceptionEndAllowance" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="SetEndAllowance" streamable="no" on-no-match="shallow-copy"/>
    
    <xsl:key name="LookupTableDetails" match="wd:Lookup_Table/wd:Advanced_Lookup_Table" use="wd:Advanced_Lookup_Table_Reference/wd:ID[@wd:type eq 'Advanced_Lookup_Table_ID']"/>
    
    <xsl:template match="Results">
        <Allowances>
            <xsl:apply-templates/>
        </Allowances>
    </xsl:template>
    
    <!-- Copy normal Allowance Updates -->
    <xsl:template match="Allowance[PostAdjustmentTransitionalAllowanceMap/Amounts/YES => contains('-') => not()]">
        <xsl:copy-of select="."/>
        <!--  This is only for log logic -->
        <xsl:apply-templates mode="AddMessageLog" select="."/>
    </xsl:template>
    
    <!-- Work with Exception Allowance Updates -->
    <xsl:template match="Allowance[PostAdjustmentTransitionalAllowanceMap/Amounts/YES => contains('-') and PostAdjustmentTransitionalAllowanceMap/LookupTableRefIDs/ID]">
        <xsl:apply-templates mode="ExceptionEndAllowance"/>
    </xsl:template>
    
    <xsl:template match="LookupTableRefIDs/ID" mode="ExceptionEndAllowance">
        <xsl:variable name="LookupTableRefID" select="."/>
        <xsl:variable name="LookupTableDetails" select="key('LookupTableDetails', $LookupTableRefID)"/>
        <xsl:variable name="LastSnapshotDate" select="sort($LookupTableDetails/wd:Advanced_Lookup_Table_Data/wd:Snapshot_Data/wd:Effective_Date)[last()]"/>
        
        <xsl:variable name="IncludeFilter" select="../../CombineIncludeFilter"/>
        <xsl:variable name="ExcludeFilter" select="../../ExcludeFilter"/>
        
        <xsl:variable name="AmountOfLastSnapshot"
            select="$LookupTableDetails/wd:Advanced_Lookup_Table_Data/wd:Snapshot_Data[wd:Effective_Date = $LastSnapshotDate]/wd:Row_Data/wd:Lookup_Return_Amount_a"/>
        
        <xsl:if test="$AmountOfLastSnapshot != '0'">
            
            <xsl:copy select="../../../.">
                <xsl:message select="
                    ssk:flexLog(
                    'info',
                    (
                    'Value in the file was removed. Lookup Table will be set to 0.'
                    , $LookupTableRefID
                    , EffectiveDate
                    , '0'
                    , DutyStationInfo
                    , $IncludeFilter
                    , $ExcludeFilter
                    ))"/>
                <xsl:apply-templates mode="SetEndAllowance">
                    <xsl:with-param name="LookupTableRefID" select="$LookupTableRefID" tunnel="yes"/>
                </xsl:apply-templates>
            </xsl:copy>
        </xsl:if>
    </xsl:template>
    
    <!-- DNU This logic - Change Effective Date to Last Day of Previous Month
    <xsl:template match="EffectiveDate/text()" mode="SetEndAllowance">
        <xsl:text>{wd:LastDayOfPreviousMonth(.)}</xsl:text>
    </xsl:template>-->
    
    <xsl:template match="Amounts/YES/text()" mode="SetEndAllowance">
        <xsl:text>0</xsl:text>
    </xsl:template>
    
    <xsl:template match="LookupTableRefIDs" mode="SetEndAllowance">
        <xsl:param name="LookupTableRefID" tunnel="yes"/>
        
        <xsl:copy>
            <ID>{$LookupTableRefID}</ID>
        </xsl:copy>
    </xsl:template>
    
    
    
    <xsl:function name="wd:LastDayOfPreviousMonth">
        <xsl:param name="Date"/>
        <xsl:variable name="Tokens" select="$Date => tokenize('-')"/>
        
        <xsl:text>{xs:date($Tokens[1] || '-' || $Tokens[2] || '-01') - xs:dayTimeDuration('P1D')}</xsl:text>
    </xsl:function>
    
</xsl:stylesheet>
