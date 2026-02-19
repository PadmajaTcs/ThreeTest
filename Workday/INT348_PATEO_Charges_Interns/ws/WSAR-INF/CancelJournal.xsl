<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:r1="urn:com.workday.report/INT348_-_Journals"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:this="urn:this"
    exclude-result-prefixes="xs this tv is wd r1" version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:param name="currentDate"/>
    <xsl:param name="ia.JournalSource"/>
    
    
    <xsl:template match="r1:Report_Data">
        <xsl:for-each select="r1:Report_Entry">
            <xsl:apply-templates select="."/>
        </xsl:for-each>
    </xsl:template>
    
    <xsl:template match="r1:Report_Entry">
        
        <!--  Cancel Journal  -->
        <wd:Cancel_Accounting_Journal_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v41.2"> 
            <wd:Accounting_Journal_Reference wd:Descriptor="Accounting_Journal_ID">
                <wd:ID wd:type="Accounting_Journal_ID">
                    <xsl:value-of select="r1:Journal/r1:ID[@r1:type='Accounting_Journal_ID']"/>
                </wd:ID>
            </wd:Accounting_Journal_Reference>
            <wd:Financials_Business_Process_Parameters>
                <wd:Auto_Complete>false</wd:Auto_Complete>
                <wd:Comment_Data>
                    <wd:Comment>
                        <xsl:text>Cancelling journal for </xsl:text>
                        <xsl:value-of select="r1:External_Reference_ID"/>
                        <xsl:text> on </xsl:text>
                        <xsl:value-of select="$currentDate"/>
                        <xsl:text>due to amendment</xsl:text>
                    </wd:Comment>
                </wd:Comment_Data>
            </wd:Financials_Business_Process_Parameters>
        </wd:Cancel_Accounting_Journal_Request>
    </xsl:template>
</xsl:stylesheet>