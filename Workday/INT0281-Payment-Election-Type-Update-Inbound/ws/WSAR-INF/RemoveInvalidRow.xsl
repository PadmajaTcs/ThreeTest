<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="2.0">
    
    <xsl:output method = "xml" indent="no"/> 
    
    <xsl:template match="Root">
        <Root>
            <xsl:copy-of select="*[REASONCODE = 'C01' or  REASONCODE = 'C02' or REASONCODE = 'C03' or REASONCODE = 'C05' or REASONCODE = 'C06' or REASONCODE = 'C07']"/>
        </Root>
    </xsl:template>
</xsl:stylesheet>