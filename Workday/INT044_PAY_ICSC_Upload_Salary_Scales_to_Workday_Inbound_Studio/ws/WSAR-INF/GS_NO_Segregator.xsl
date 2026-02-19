<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ns0="http://ICSC/textschema/"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    version="3.0">
    <xsl:template match="/">
        <root>
            <xsl:for-each-group select="ns0:File/Entry" group-by="Header/ns0:Category">
                <ns0:File xmlns:ns0="http://ICSC/textschema/">
         <xsl:for-each select="current-group()">
             <xsl:copy-of select="."></xsl:copy-of>
         </xsl:for-each>
                </ns0:File>
        </xsl:for-each-group>
            
        </root>
    </xsl:template>
</xsl:stylesheet>