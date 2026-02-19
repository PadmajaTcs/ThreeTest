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
            <xsl:choose>
                <xsl:when test="starts-with(wd:questionnaire,'Birth')">
                    <wd:document_category>Birth Certificate</wd:document_category> 
                </xsl:when>
                <xsl:when test="starts-with(wd:questionnaire,'Declaration')">
                    <wd:document_category>Background Check</wd:document_category> 
                </xsl:when>
                <xsl:when test="starts-with(wd:questionnaire,'Educational') or starts-with(wd:questionnaire,'Proof') ">
                    <wd:document_category>Education</wd:document_category> 
                </xsl:when>
                <xsl:when test="starts-with(wd:questionnaire,'Government')">
                    <wd:document_category>Employment Eligibility</wd:document_category> 
                </xsl:when>
                <xsl:when test="starts-with(wd:questionnaire,'Medical')">
                    <wd:document_category>Personal Information</wd:document_category> 
                </xsl:when>
                <xsl:when test="starts-with(wd:questionnaire,'Passport')">
                    <wd:document_category>Passports and Visas</wd:document_category> 
                </xsl:when>
                
            </xsl:choose>
            
        </xsl:copy>
    </xsl:template>
    
    
</xsl:stylesheet>