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

    <!-- This file exists to satisfy XSLT dependencies in SSK118 when CloudLogging is used for output -->

    <xsl:function name="this:customFlexLogFunction">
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
        
        <xsl:sequence select="()"/>
    </xsl:function>
</xsl:stylesheet>
