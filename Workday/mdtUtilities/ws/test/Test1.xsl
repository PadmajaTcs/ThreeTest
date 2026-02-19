<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:param name="mdt_baseURL"/>
    <xsl:param name="mdt_outputDirectory"/>
    <xsl:param name="mdt_attachEvent"/>
    
    <xsl:template match="/">
        <Output>
            <BaseURL><xsl:value-of select="$mdt_baseURL"/></BaseURL>
            <OutputDirectory><xsl:value-of select="$mdt_outputDirectory"/></OutputDirectory>
            <AttachEvent><xsl:value-of select="$mdt_attachEvent"/></AttachEvent>
            <xsl:copy-of select="*"/>
        </Output>
    </xsl:template>
</xsl:stylesheet>