<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="#all"
    version="3.0">
    
    <xsl:mode streamable="no" on-no-match="shallow-copy"/>
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:template match="/Documents">
        <Documents>
            <xsl:apply-templates select="Document">
            	<xsl:sort select="Filename" order="descending"/>
            </xsl:apply-templates>
        </Documents>
    </xsl:template>
</xsl:stylesheet>
