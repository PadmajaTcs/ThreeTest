<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xsd"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/response">
        <response>
            <success><xsl:value-of select="@success"/></success>
            <xsl:apply-templates/>
        </response>
    </xsl:template>
    
    <xsl:template match="messages">
        <messages>true</messages>
    </xsl:template>
</xsl:stylesheet>
