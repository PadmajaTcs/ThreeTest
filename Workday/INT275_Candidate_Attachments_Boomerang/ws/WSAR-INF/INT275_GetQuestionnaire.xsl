<?xml version='1.0' encoding='UTF-8'?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:wd="urn:com.workday/bsvc"
    version="2.0">
    
    <xsl:template match="@* | node()">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()"/>
        </xsl:copy> 
    </xsl:template>
    
    <xsl:template match="wd:CF_INT275_group">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()"/>
            <wd:questionnaire><xsl:value-of select="../wd:CF_INT275_Questionnaire_group[wd:name/wd:ID[@wd:type='Questionnaire_Attachment_ID'] = current()/wd:referenceID]/wd:Questionnaire/@wd:Descriptor"/></wd:questionnaire>
        </xsl:copy>
    </xsl:template>
    
    
</xsl:stylesheet>