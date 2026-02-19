<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="3.0">

    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:output method="xml" encoding="UTF-8" indent="false"/>
    
    <xsl:template match="/">
        <root>
            <xsl:for-each-group select="/root/email" group-by="/root/email">
                <email><xsl:value-of select="current-grouping-key()"/></email>
            </xsl:for-each-group>
        </root>
    </xsl:template>
    
</xsl:stylesheet>