<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="api.request" select="'xx'"/>
    
    <xsl:mode streamable="yes" on-no-match="deep-copy"/>
    
    <xsl:template match="/">
        <xsl:element name="wd:{$api.request}">
          
            <xsl:apply-templates/>
        </xsl:element>
            
       
    </xsl:template>
    
</xsl:stylesheet>