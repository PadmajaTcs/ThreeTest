<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:param name="p.Parameter1"/>
    <xsl:param name="p.Parameter2"/>
    <xsl:param name="p.Parameter3"/>
    <xsl:param name="p.Parameter4"/>
    
    <!-- Add create new ad hoc payee -->
    <xsl:template match="wd:Payee_Reference">
        <xsl:copy-of select="."/>
        <wd:Create_new_Ad_hoc_Payee_Name>1</wd:Create_new_Ad_hoc_Payee_Name>
    </xsl:template>
    
    <!-- removes original -->
    <xsl:template match="wd:Create_new_Ad_hoc_Payee_Name"/>
    
</xsl:stylesheet>
