<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:pi="urn:com.workday/picof"
    exclude-result-prefixes="xs" version="3.0">

    <xsl:template match="Results">
        <pi:Results>
            <xsl:copy-of select="*"/>
        </pi:Results>
    </xsl:template>

</xsl:stylesheet>
