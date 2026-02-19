<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    xmlns:this="localhost"
    exclude-result-prefixes="xsd wd ssk this"
    version="3.0">
    
    <!-- Starter Template Instructions -->
    
    <!-- 
    Copy and Paste this file to get started.  The path relative to WSAR-INF is set on the 'inFlexLogCustomFunctionPath' parameter of the ReportResultsOfCallSoapImport component.
    This example is based on the Compensation/Import_Eligible_Earnings_Override_Request service.

    The namespace is expected to be "localhost", please do not either change the namespace definition on line 7 or the namespace alias in the function element.  There is no need to change these values - they are set to work with the component code.

    The function parameters should not be changed.  Do not add/remove parameters, change their names or data types.
        isSuccess indicates if the function is being called in response to success or matching to an Import Process Message retrieved from the tenant.
        importRequest is the name of the WWS Request being reported on and can be used for service-specific message details.
        logName will be set automatically based on component input parameters.
        importProcessWID will be set automatically for the background process being reported.
        lineNumber identifies which record from the original request experienced the error. 
        importProcessMessage is a full copy of the wd:Import_Process_Message element related to the original record.
        summaryRecords is a sequence of full copies of related-information records associated with the original record, e.g. a Batch ID for Payroll Imports.
        requestRecord is a full copy of the original record.
        emptyValue is to be used as a column placeholder and the second argument to this:getLogValue for when data could be empty/not available.
        flexLogBuilderFunction a pre-defined function provided by each XSLT that will generate the properly-formatted message for FlexLog.
        
    When building the sequence, i.e. the list of items inside of the parentheses (sequence constructor) as the third argument to the $flexLogBuilderFunction function,
        ensure that XPath expressions evaluate to a single value and not multiple values such as a node set.  Ensure also that any values which could return null or 
        empty strings are wrapped by the this:getLogValue function provided below.  If the value is an empty sequence/node, empty string, etc. the value will not be 
        recognized in the constructed sequence, and this will cause the corresponding log column to be skipped rather than output as empty - shifting your log fields 
        to the left and causing mis-alignment.  
    
    -->
    <xsl:function name="this:getLogValue" as="item()">
        <xsl:param name="dataValue" as="item()?"/>
        <xsl:param name="emptyValue" as="xsd:string"/>
        
        <xsl:value-of select="if (empty($dataValue) or not(exists($dataValue)) or $dataValue = '') then $emptyValue else $dataValue"/>
    </xsl:function>
    
    <xsl:function name="this:customLog">
        <xsl:param name="isSuccess" as="xsd:boolean"/>
        <xsl:param name="importRequest" as="xsd:string"/>
        <xsl:param name="logName" as="xsd:string"/>
        <xsl:param name="importProcessWID" as="xsd:string"/>
        <xsl:param name="lineNumber" as="xsd:string?"/>
        <xsl:param name="importProcessMessage" as="item()?"/>
        <xsl:param name="summaryRecords" as="item()*"/>
        <xsl:param name="requestRecord" as="item()?"/>
        <xsl:param name="emptyValue" as="xsd:string"/>
        <xsl:param name="flexLogBuilderFunction" as="function(xsd:string, xsd:string, item()*) as xsd:string"/>
        
        <xsl:choose>
            <xsl:when test="$isSuccess">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        'info',
                        (
                            concat($importRequest, ' Success'),
                            'No errors reported',
                            $importProcessWID, 
                            $lineNumber,
                            $emptyValue,
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, ' Error'),
                            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary,
                            $importProcessWID, 
                            $lineNumber,
                            '11802', 
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue)
                        )
                    )
                "/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>
</xsl:stylesheet>
