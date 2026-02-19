<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
    xmlns:ctx="java:com.capeclear.mediation.MediationContext"
    xmlns:etv="urn:com.workday/etv"
    xmlns:xtt="urn:com.workday/xtt"

    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    xmlns:diff="urn:com.workday/reportdiff"
 
    xmlns:wd="urn:com.workday.report/CR_INT_Custom_Report"
    exclude-result-prefixes="xsd tube ctx ssk diff"
    version="3.0">
    
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
    <xsl:param name="sskXsltLibReportDiff" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibReportDiff')" static="yes"/>
    <!--
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
    <xsl:param name="sskXsltLibReportDiff" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibReportDiff')" static="yes"/>

		FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
	
		Comment out the parameter definitions above for sskXsltLibMessage and sskXsltLibReportDiff and then uncomment the ones below.
		Update the file path to be accurate for your system and workspace.  The ones given below illustrate a Windows-based PC, MAC, and the VCR default workspace (for consultants) respectively.	
		
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/C:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibReportDiff" as="xsd:string" select="'file:/C:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk149/SSK149_FunctionLib_ReportDiff.xsl'" static="yes"/>

    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibReportDiff" as="xsd:string" select="'file:/Users/john.smail/workspace/YourWorkspaceFolder/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk149/SSK149_FunctionLib_ReportDiff.xsl'" static="yes"/>
    
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/H:/Studio/Default/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibReportDiff" as="xsd:string" select="'file:/H:/Studio/Default/YourAssemblyProjectFolder/ws/WSAR-INF/xslt/ssk149/SSK149_FunctionLib_ReportDiff.xsl'" static="yes"/>
	-->

    <!-- 
    	This is essential and do not remove the following line of code.  
    	
    	The XSLT library of message-logging functions is included based on the static param above.
    	The param contains the path to the library file, and it is evaluated before the stylesheet is compiled so it can be set dynamically.
    -->
    <xsl:include _href="{$sskXsltLibMessage}"/>
    <xsl:include _href="{$sskXsltLibReportDiff}"/>
    
    <!--
       Changes to be made to this framework / template:
       1. Change the wd namespace in the xsl:stylesheet defintion above to match your integration's custom report
       2. Replace the xsl:copy-of in the wd:Report_Entry template - see further comments below
    -->
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip" name="in-memory"/>
    
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:template match="/">
        <Root>
            <xsl:for-each select="wd:Report_Data/wd:Report_Entry/copy-of()">
                <xsl:apply-templates select="." mode="in-memory"/>
            </xsl:for-each>
        </Root>        
    </xsl:template>
    
    <xsl:template match="wd:Report_Entry" mode="in-memory">
        <xsl:if test="ssk:isAdded(.) or ssk:isRemoved(.) or ssk:isChanged(.)">
            <!--
                For illustration / example purposes, this transformation simply copies the Report_Entry record.
                The xsl:copy-of should be removed and replaced by the specific transformation needed per the target.
            -->
            <xsl:copy-of select="."/>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
