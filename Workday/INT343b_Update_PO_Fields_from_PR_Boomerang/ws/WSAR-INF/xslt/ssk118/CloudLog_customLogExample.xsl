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
        
		<!-- function options for ssk:createMessage are one of the following:
			ssk:createMessage(summary)
			ssk:createMessage(level, summary)
			ssk:createMessage(level, summary, details)
			ssk:createMessage(level, summary, details, referenceId)
			ssk:createMessage(level, summary, details, referenceId, recordNumber, localIn, errorCode, supportData)
			 -->

        <xsl:message select="ssk:createMessage(
            $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.), 
            'Issue with Import WWS Data', 
            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.), 
            $importProcessWID, 
            $importProcessMessage/wd:Import_Process_Message_Data/wd:Line_Number/xsd:string(.), 
            'Call_CloudLogXSLTMessages_Dynamic_118', 
            '11802', 
            concat(
	            'The Reference Id contains the WID of the background process executing the import.  The timestamp of the error reported by the tenant is ',
    	        ./wd:Import_Process_Message_Data/wd:Timestamp/xsd:string(.),
        	    '.',
            	concat(
            		'  The original import request line data was: ', 
            		normalize-space(serialize($requestRecord))
           		)
       		)
   		)"/>
    </xsl:function>
</xsl:stylesheet>
