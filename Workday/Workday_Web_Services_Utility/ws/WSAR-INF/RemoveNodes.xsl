<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>

    <!-- Deletes Ship to Address, Ship to Contact or Deliver To because of validation: 103$54084 -->
    <xsl:template match="wd:Ship_To_Address_Reference | wd:Ship_To_Contact_Reference | wd:Deliver_To_Reference"/>

</xsl:stylesheet>
