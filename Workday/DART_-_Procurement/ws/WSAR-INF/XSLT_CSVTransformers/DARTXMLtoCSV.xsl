<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet exclude-result-prefixes="xsl wd" version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc">
	<xsl:output method="text" />
	<xsl:param name="p.header" />
	<xsl:variable name="sep" select="','" />
	<xsl:variable name="crlf" select="'&#10;'" />

	<xsl:template match="/root">
		<xsl:value-of select="$p.header"/>
		<xsl:value-of select="$crlf" />
		<xsl:for-each select="note/node">
			<xsl:for-each select="child::node()[string-length(text()) > 0]">
				<xsl:choose>
					<xsl:when test="position() = last()">
						<xsl:value-of select="normalize-space(text())" />
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat(normalize-space(text()),$sep)" />
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
			<xsl:value-of select="$crlf" />
		</xsl:for-each>
	</xsl:template>
</xsl:stylesheet>
