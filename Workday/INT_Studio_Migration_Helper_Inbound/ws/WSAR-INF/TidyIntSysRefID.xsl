<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs "
    version="3.0">
    
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
      
    <xsl:template match="wd:Integration_System_ID | wd:ID[@wd:type='Integration_System_ID']">
        <xsl:element name="{name()}">
            <xsl:copy-of select="@*"/>
            <!--Replace spaces with underscores-->
            <xsl:variable name="no.space" select="replace(.,' ','_')"/>
            <!--Remove any non alpha numeric characters (excluding underscores and / and hyphens)-->
            <xsl:value-of select="replace($no.space,'[^a-zA-Z0-9_/-]','')"/>
        </xsl:element>
    </xsl:template>
    
  
 
 
</xsl:stylesheet>