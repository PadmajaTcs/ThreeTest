<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <!--
        Extract integration service attachment data from a Get_Integration_Systems response.  Generate an error if multiple attachments are detected
        -->
    
    <xsl:output method="text" />
    <!-- 
    		This optional parameter is used to select the integration system from which the attachment will be extracted.  If no value is
    		provided then the first encountered integration system will be used
     -->
     
    <xsl:param name="integrationSystemWID" select="()" as="xs:string?"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    
    <xsl:template match="/">
        <xsl:apply-templates select="*"/>
        <xsl:if test="accumulator-after('CountAttachments') > 1">
            <xsl:message terminate="yes" error-code="1000" select="'Multiple integration service attachments were detected.  Only one is allowed'"/>
        </xsl:if>

    </xsl:template>
    
    <xsl:template match="wd:Response_Data/wd:Integration_System/wd:Integration_System_Data[boolean(accumulator-before('OutputFromCurrent'))]">
        <xsl:value-of select="wd:Integration_Service_Data/wd:Integration_Attachment_Service_Data/wd:Attachment_Data/wd:File"/>
    </xsl:template>
    
    <xsl:accumulator streamable="yes" name="ISCount" as="xs:integer" initial-value="0">
        <xsl:accumulator-rule match="wd:Response_Data/wd:Integration_System" select="1+$value"/>
    </xsl:accumulator>
    
    <!--
        Determine whether we can safely output the current integration system
        -->
    
    <xsl:accumulator streamable="yes" name="OutputFromCurrent" as="xs:boolean" initial-value="false()">
        <xsl:accumulator-rule match="wd:Response_Data/wd:Integration_System" select="false()"/>
        <xsl:accumulator-rule match="wd:Response_Data/wd:Integration_System/wd:Integration_System_Reference/wd:ID[@wd:type='WID' and exists($integrationSystemWID)]/text()" select=". = $integrationSystemWID"/>
        <xsl:accumulator-rule match="wd:Response_Data/wd:Integration_System/wd:Integration_System_Reference[not(exists($integrationSystemWID))]" select="accumulator-before('ISCount')=1"/>
    </xsl:accumulator>
    
    <!--
        Count the number of attachments in the integration system which is selected for processing
        -->
    <xsl:accumulator streamable="yes" name="CountAttachments" as="xs:integer" initial-value="0">
        <xsl:accumulator-rule match="wd:Response_Data/wd:Integration_System/wd:Integration_System_Data/wd:Integration_Service_Data/wd:Integration_Attachment_Service_Data/wd:Attachment_Data/wd:File[boolean(accumulator-before('OutputFromCurrent'))]" select="1+$value"/>
    </xsl:accumulator>
    
</xsl:stylesheet>