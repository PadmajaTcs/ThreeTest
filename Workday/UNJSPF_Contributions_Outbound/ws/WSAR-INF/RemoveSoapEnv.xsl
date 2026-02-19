<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:r1="urn:com.workday.report/INT145_Pay_Calculation_Results_for_Worker"
    exclude-result-prefixes="xs math env" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory-copy" streamable="no" on-no-match="shallow-copy"/>

    <xsl:param name="p.ParentNodeName"/>

    <xsl:template match="wd:Response_Data">
        <xsl:element name="wd:{$p.ParentNodeName}">
            <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy"/>
        </xsl:element>
    </xsl:template>
    
    <xsl:template match="r1:Report_Data">
        <xsl:element name="r1:{$p.ParentNodeName}">
            <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy"/>
        </xsl:element>
    </xsl:template>

</xsl:stylesheet>
