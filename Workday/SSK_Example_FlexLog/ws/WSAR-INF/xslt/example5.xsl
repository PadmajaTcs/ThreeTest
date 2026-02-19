<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:etv="urn:com.workday/etv"
    exclude-result-prefixes="xsd"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:template match="/root">
        <messages>
        <xsl:iterate select="*/copy-of()">
            <xsl:variable name="s" select="s"/>
            <xsl:variable name="d" select="d"/>
            <xsl:variable name="v1" select="v1"/>
            <xsl:variable name="v2" select="v2"/>
            <xsl:variable name="v3" select="v3"/>
            <xsl:variable name="v4" select="v4"/>
            <xsl:variable name="v5" select="v5"/>
            <xsl:variable name="v6" select="v6"/>
            <xsl:variable name="v7" select="v7"/>
            <message etv:omit="true" etv:severity="INFO" etv:message="{$s}" etv:target="{$v3}" etv:targetWID="{$v4}" etv:targetID="{$v5}" etv:targetOf="{$v2}" etv:errorCode="{$v1}"/>
        </xsl:iterate>
        </messages>
    </xsl:template>
</xsl:stylesheet>
