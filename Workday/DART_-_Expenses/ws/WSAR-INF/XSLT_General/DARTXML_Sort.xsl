<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet exclude-result-prefixes="xsl wd" version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc">
	<xsl:param name="p.header" />
	<xsl:param name="p.run.in.debug.mode" />
	<xsl:variable name="sep" select="','" />
	<xsl:variable name="crlf" select="'&#10;'" />

	<xsl:template match="/root">
		<root>
			<!--<xsl:for-each select="note">
				<note>
					<xsl:for-each select="node">
						<xsl:sort select="code"/>
							<xsl:copy-of select="."/>
					</xsl:for-each>
				</note>				
			</xsl:for-each>-->
			<note>
				<xsl:for-each select="note/node">
					<xsl:sort select="code"/>
					<xsl:copy-of select="."/>
				</xsl:for-each>
			</note>			
		</root>
	</xsl:template>
</xsl:stylesheet>
