<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    xmlns:this="localhost"
    exclude-result-prefixes="xsd wd ssk this"
    version="3.0">
    
    <!-- DO NOT DELETE, RENAME, MOVE OR OTHERWISE MODIFY THIS FILE -->

    <!-- This file exists to satisfy XSLT dependencies in SSK118 when FlexLogging is used for output -->

    <xsl:function name="this:customCloudLogFunction">
        <xsl:param name="isSuccess" as="xsd:boolean"/>
        <xsl:param name="importRequest" as="xsd:string"/>
        <xsl:param name="importProcessWID" as="xsd:string"/>
        <xsl:param name="lineNumber" as="xsd:string?"/>
        <xsl:param name="importProcessMessage" as="item()?"/>
        <xsl:param name="summaryRecords" as="item()*"/>
        <xsl:param name="requestRecord" as="item()?"/>
        
        <xsl:choose>
            <xsl:when test="$isSuccess">
                <xsl:message select="ssk:createMessage(
                    'info', 
                    concat($importRequest, ' Success Audit'), 
                    '', 
                    $importProcessWID, 
                    $lineNumber, 
                    'Call_CloudLogXSLTMessages_Dynamic_118', 
                    '', 
                    'For more detailed reporting, you may provide a custom logging function and reference it on the inPathToCustomFunction parameter of the ReportResultsOfCallSoapImport SSK component.  See WSAR-INF/xslt/ssk118/CloudLog_customLogExample.xsl for a sample.'
                )"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:message select="ssk:createMessage(
                    $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.), 
                    'Issue with Import WWS Data', 
                    ./wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.), 
                    $importProcessWID, 
                    ./wd:Import_Process_Message_Data/wd:Line_Number/xsd:string(.), 
                    'Call_CloudLogXSLTMessages_Dynamic_118', 
                    '11802', 
                    'For more detailed reporting, you may provide a custom logging function and reference it on the inPathToCustomFunction parameter of the ReportResultsOfCallSoapImport SSK component.  See WSAR-INF/xslt/ssk118/CloudLog_customLogExample.xsl for a sample.'
                )"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>
</xsl:stylesheet>
