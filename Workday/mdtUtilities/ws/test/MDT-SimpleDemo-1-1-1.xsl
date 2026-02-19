<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:bsvc="urn:com.workday/bsvc"    
    xmlns:mdti="urn:com.workday/multiDocumentTransform/Input"
    xmlns:mdto="urn:com.workday/multiDocumentTransform/Output"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <!-- 
    		This stylesheet is used to generate a simple output file, messages in the default cloud-log and one message in an additional cloud-log
     -->
    
    <xsl:param name="mdt_attachEvent"/>
    <xsl:param name="mdt_baseURL"/>
    <xsl:param name="mdt_utilBaseURL"/>
    
    <xsl:mode on-no-match="shallow-skip"/>
    
    <xsl:template match="mdti:Input">
        <mdto:Files>
            <!--
                Set up the configuration of the default cloud-log
                -->
            
            <mdto:CloudLog mdto:filename="SampleLog.csv" mdto:type="csv" mdto:retentionPeriod="P14D" mdto:labels="Diagnostic Audit" mdto:attachmentEventWID="{$mdt_attachEvent}"/>
            
            <xsl:apply-templates/>
            
            <mdto:CloudLog mdto:level="info" mdto:message="There are {count(mdti:Files/*/mdti:File)} files in the input document"/>
            <mdto:CloudLog mdto:message="BaseURl = {$mdt_baseURL}"/>
            <mdto:CloudLog mdto:message="Util BaseURL = {$mdt_utilBaseURL}"/>
            
            <mdto:File mdto:filename="CopyOfInput.xml" mdto:deliverable="true" mdto:attachmentEventWID="{$mdt_attachEvent}" mdto:labels="Output Document">
                <xsl:copy-of select="."/>
            </mdto:File>
            
            <mdto:CloudLog mdto:name="Additional" mdto:filename="AdditionalLog.csv" mdto:type="csv" mdto:retentionPeriod="P14D" mdto:labels="Diagnostic Audit" mdto:attachmentEventWID="{$mdt_attachEvent}"
                mdto:message="This is a sample entry in an additional log"/>
            
        </mdto:Files>
    </xsl:template>
    
    
    
</xsl:stylesheet>