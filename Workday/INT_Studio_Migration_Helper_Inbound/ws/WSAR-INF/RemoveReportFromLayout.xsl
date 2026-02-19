<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="wd:Default_Layout_for_Custom_Report_Reference | wd:Layout_for_Custom_Report_Reference | wd:Custom_Business_Form_Layout_Token_Data">
    </xsl:template>
    
</xsl:stylesheet>