<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<xsl:mode on-no-match="shallow-skip"/>

	<xsl:template match="/*/*/*">
		<!-- An XPath expression which will fail at runtime if we have multiple children of this second-level node -->
		<xsl:value-of select="number(*)"/>
	</xsl:template>

</xsl:stylesheet>