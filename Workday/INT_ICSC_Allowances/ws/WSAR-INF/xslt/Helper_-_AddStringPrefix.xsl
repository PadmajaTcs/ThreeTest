<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    exclude-result-prefixes="xs" version="3.0">
    
    <xsl:mode on-no-match="shallow-copy"/>
    
    <xsl:template match="*[not(*)]/text()">
        <xsl:value-of select="concat('STRING_PREFIX_REMOVE_ME', .)"/>
    </xsl:template>
    
    <!-- Remove log Tag -->
    <xsl:template match="Log"/>
    
</xsl:stylesheet>