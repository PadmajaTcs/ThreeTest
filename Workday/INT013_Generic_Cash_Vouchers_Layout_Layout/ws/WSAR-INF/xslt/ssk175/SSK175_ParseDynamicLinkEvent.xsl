<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
	xmlns:wd="urn:com.workday/bsvc"
	exclude-result-prefixes="xsd env wd"
	version="3.0">
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>
	<xsl:output method="text" indent="no" encoding="UTF-8"/>
   
	<xsl:template match="/">
      <xsl:apply-templates/>
	</xsl:template>
   
   <xsl:template match="wd:Message_Summary">
      <xsl:variable name="textValue" as="xsd:string?" select="./text()"/>
      <xsl:if test="starts-with($textValue, 'Launched by API via SSK from Integration Event WID: ')">
         <xsl:value-of select="substring-after($textValue, 'Launched by API via SSK from Integration Event WID: ')"/>
      </xsl:if>
   </xsl:template>
</xsl:stylesheet>
