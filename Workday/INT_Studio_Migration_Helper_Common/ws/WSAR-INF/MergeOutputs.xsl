<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:math="http://www.w3.org/2005/xpath-functions/math" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs math" version="3.0">

  <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
  <xsl:mode streamable="yes" on-no-match="deep-copy" name="deepcopy"/>

  <xsl:param name="p.web.service.version"/>

  <xsl:template match="/root">
    <wd:root wd:version="{$p.web.service.version}">
      <xsl:apply-templates select="*/*" mode="deepcopy"/>
    </wd:root>
  </xsl:template>

</xsl:stylesheet>
